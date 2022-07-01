From: "2b" <2b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iptables: crashes on nft conntrack rules: "double free detected"
Date: Fri, 01 Jul 2022 20:59:22 +0000
Message-ID: <175684.c1172708082@nixpkgs.nixlore.dev>
In-Reply-To: <175684@nixpkgs.nixlore.dev>
References: <175684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175684#issuecomment-1172708082
X-GitHub-Login: 2b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the rules are correct from the `nftables` perspective.

If you switch opensnitch's firewall backend from the default `nftables` to `iptables` (another workaround for this issue) via `services.opensnitch.settings.Firewall = "iptables"` option or by direct editing `/etc/opensnitchd/default-config.json`, `iptables` would be able to read the `mangle` table without any issue (`opensnitchd` service should be restarted after a backend change).

As it turns out it's [known issue](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=970267) - when a conntrack rule is added via `nft` tool, `iptables` is unable to read a table with that rule.
