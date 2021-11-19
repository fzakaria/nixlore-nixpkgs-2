From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to define per-interface hostnames with networkd backend
Date: Fri, 19 Nov 2021 16:30:34 +0000
Message-ID: <146566.c974220931@nixpkgs.nixlore.dev>
In-Reply-To: <146566@nixpkgs.nixlore.dev>
References: <146566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146566#issuecomment-974220931
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eh. Apparently there are two ways to use `networkd` in NixOS:

1. You may set `network.useNetworkd` to `true` and define regular abstract Nix rules the same way you do it for NetworkManager or the scripting backend.
2. You may set `systemd.network.enable` to true and configure it directly writing systemd-specific rules in Nix configuration.

I would like to be able to use first approach, though in my case I have to stick with scripting backend, because networkd backend does not allow me to customize `[DHCP]` section on networkd config files (and yes, it ignores or, maybe, overwrites changes made  by systemd.network options).
