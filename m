From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgudev: fix cross failing to build checks
Date: Thu, 27 Jul 2023 18:45:37 +0000
Message-ID: <245761.rc1276692490@nixpkgs.nixlore.dev>
In-Reply-To: <245761.patch.6e9e74cd88f4@nixpkgs.nixlore.dev>
References: <245761@nixpkgs.nixlore.dev> <245761.patch.6e9e74cd88f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245761#discussion_r1276692490
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgudev/default.nix b/pkgs/development/libraries/libgudev/default.nix
> @@ -46,6 +45,10 @@ stdenv.mkDerivation (finalAttrs: {
>      umockdev
>    ];
>  
> +  mesonFlags = [
> +    (lib.mesonEnable "tests" finalAttrs.finalPackage.doCheck)

Why not just `finalAttrs.doCheck`?
