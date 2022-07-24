From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pciutils, ntfs3g: don't pull in `kmod` on darwin
Date: Sun, 24 Jul 2022 17:23:59 +0000
Message-ID: <182720.rc928288651@nixpkgs.nixlore.dev>
In-Reply-To: <182720.rc928288119@nixpkgs.nixlore.dev>
References: <182720@nixpkgs.nixlore.dev> <182720.rc928288119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182720#discussion_r928288651
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/pciutils/default.nix b/pkgs/tools/system/pciutils/default.nix
> @@ -14,8 +14,10 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ zlib kmod which ] ++
> -    lib.optional stdenv.hostPlatform.isDarwin IOKit;
> +  buildInputs = [ zlib ]
> +    ++ lib.optional stdenv.hostPlatform.isLinux kmod
> +    ++ [ which ]

The goal is to prevent any rebuilds on `linux`. `pciutils` gets pulled in by `systemd` and quite a few other packages. Might be a bit too disruptive for `staging-next`. To make it a no-op I preserved the original ordering. It' makes it a bit more verbose.
