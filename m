From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] twingate: 1.0.83 -> 2023.227.93198
Date: Thu, 17 Aug 2023 09:39:58 +0000
Message-ID: <249324.rc1296948183@nixpkgs.nixlore.dev>
In-Reply-To: <249324.patch.db49b5ca9488@nixpkgs.nixlore.dev>
References: <249324@nixpkgs.nixlore.dev> <249324.patch.db49b5ca9488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249324#discussion_r1296948183
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/twingate/default.nix b/pkgs/applications/networking/twingate/default.nix
> @@ -33,6 +33,8 @@ stdenv.mkDerivation rec {
>      autoPatchelfHook
>    ];
>  
> +    unpackCmd = "mkdir root ; dpkg-deb -x $curSrc root";

This is not needed anymore, unless the dpkg hook changes aren't in stable?
