From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powerdns: 4.3.1 -> 4.6.1
Date: Tue, 15 Mar 2022 15:03:50 +0000
Message-ID: <164116.rc827082386@nixpkgs.nixlore.dev>
In-Reply-To: <164116.patch.fc49bc19edd8@nixpkgs.nixlore.dev>
References: <164116@nixpkgs.nixlore.dev> <164116.patch.fc49bc19edd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164116#discussion_r827082386
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/powerdns/default.nix b/pkgs/servers/dns/powerdns/default.nix
> @@ -1,44 +1,43 @@
> [...]
> -  patches = [
> -    (fetchpatch { # remove for >= 4.4.0
> -      name = "gcc-10_undefined-reference.diff";
> -      url = "https://github.com/PowerDNS/pdns/commit/05c9dd77b28.diff";
> -      sha256 = "1m9szbi02h9kcabgw3kb8k9qrb54d34z0qzizrlfiw3hxs6c2zql";
> -    })
> -  ];
> +  patches = [ ./version.patch ];

It's convention to add a comment explaining why we patch things, when we do. I can probably make an educated guess, but I don't think it hurts.
