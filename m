From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mako: add jq and systemd to PATH of makoctl
Date: Thu, 23 Feb 2023 20:14:40 +0000
Message-ID: <217830.rc1116200542@nixpkgs.nixlore.dev>
In-Reply-To: <217830.rc1115833648@nixpkgs.nixlore.dev>
References: <217830@nixpkgs.nixlore.dev> <217830.rc1115833648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217830#discussion_r1116200542
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mako/default.nix b/pkgs/applications/misc/mako/default.nix
> @@ -22,6 +22,15 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  preFixup =
> +    let
> +      # make sure busctl and jq are available
> +      runtimePath = lib.makeBinPath [ systemd jq ];
> +    in
> +    ''
> +      sed -i "2 i export PATH=${runtimePath}:\$PATH" $out/bin/makoctl

The script is already being wrapped by `wrapGAppsHook`, so I didn't want to wrap it another time.

I opted to use `gappsWrapperArgs` instead, which does have the side effect of also doing this for the main mako binary. But that shouldn't really cause issues here.
