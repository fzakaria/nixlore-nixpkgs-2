From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GlobalProtect-OpenConnect: init at 1.2.6
Date: Mon, 21 Dec 2020 21:41:47 +0000
Message-ID: <106465.c749212050@nixpkgs.nixlore.dev>
In-Reply-To: <106465@nixpkgs.nixlore.dev>
References: <106465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106465#issuecomment-749212050
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was also surprised that this ended up rebuilding a bunch of stuff for me locally.  One that I remember being surprised about is `gnucash`.  So I used `nix-store -q --graph` to figure it out:

```
$ nix-store -q --graph $(nix-store -qd $(type -p gnucash)) | grep 'openconnect.*->'
"/nix/store/2p3w750xzn398kgl3hy0almaxf6i1w5f-openconnect-8.10.drv" -> "/nix/store/4hp0c8rhn57w7ylr8i61nasgfky3h75b-fix-paths.patch.drv" [color = "magenta"];
"/nix/store/bpgwzg2lb1id41v3kjlj0rid4zw86plb-openconnect-8.10.tar.gz.drv" -> "/nix/store/2p3w750xzn398kgl3hy0almaxf6i1w5f-openconnect-8.10.drv" [color = "green"];

$ nix-store -q --graph $(nix-store -qd $(type -p gnucash)) | grep '4hp0c.*->'
"/nix/store/4hp0c8rhn57w7ylr8i61nasgfky3h75b-fix-paths.patch.drv" -> "/nix/store/prv3bchmk48rvhfflznd496x9k2lbjkm-network-manager-1.26.0.drv" [color = "burlywood"];

$ nix-store -q --graph $(nix-store -qd $(type -p gnucash)) | grep 'prv3b.*->'
"/nix/store/prv3bchmk48rvhfflznd496x9k2lbjkm-network-manager-1.26.0.drv" -> "/nix/store/swgcbiq4rd9n69k6v4f17w0yv73mnkpp-libproxy-0.4.15.drv" [color = "blue"];

$ nix-store -q --graph $(nix-store -qd $(type -p gnucash)) | grep 'swgcb.*->'
"/nix/store/swgcbiq4rd9n69k6v4f17w0yv73mnkpp-libproxy-0.4.15.drv" -> "/nix/store/adc29252yixs60q7c5mjx5qv5sihy290-glib-networking-2.66.0.drv" [color = "red"];

$ nix-store -q --graph $(nix-store -qd $(type -p gnucash)) | grep 'adc292.*->'
"/nix/store/adc29252yixs60q7c5mjx5qv5sihy290-glib-networking-2.66.0.drv" -> "/nix/store/12q49n28niihvdcsc37z11llwp97cds7-geoclue-2.5.6.drv" [color = "burlywood"];

$ nix-store -q --graph $(nix-store -qd $(type -p gnucash)) | grep '12q49n.*->'
"/nix/store/12q49n28niihvdcsc37z11llwp97cds7-geoclue-2.5.6.drv" -> "/nix/store/7rnb1lz0aybng93lb6mpvsw7vbfhf2df-webkitgtk-2.30.1.drv" [color = "red"];

$ nix-store -q --graph $(nix-store -qd $(type -p gnucash)) | grep '7rnb1l.*->'
"/nix/store/7rnb1lz0aybng93lb6mpvsw7vbfhf2df-webkitgtk-2.30.1.drv" -> "/nix/store/3b1p0n2vi651q1nf510va24j5cqgla3q-gnucash-4.2.drv" [color = "red"];
```

Nothing in that chain seems obviously wrong to me, so I'll re-target to staging.
