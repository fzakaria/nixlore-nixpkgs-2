From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to define per-interface hostnames with networkd backend
Date: Fri, 19 Nov 2021 15:58:19 +0000
Message-ID: <146566.c974194228@nixpkgs.nixlore.dev>
In-Reply-To: <146566@nixpkgs.nixlore.dev>
References: <146566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146566#issuecomment-974194228
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

networkd doesn't need to explicitly expose this since you can add config options to a systemd network yourself, eg
```nix
systemd.network.networks."40-bond-untrusted" = {
  dhcpV4Config.Hostname = "vm-untrusted";
};
```
this is not entirely dissimilar to configuring dhcpcd as you suggested.
