From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xssstate: refactor drv and add `meta.mainProgram`
Date: Sat, 14 Oct 2023 21:06:34 +0000
Message-ID: <259473.rc1359645432@nixpkgs.nixlore.dev>
In-Reply-To: <259473.patch.119714f57871@nixpkgs.nixlore.dev>
References: <259473@nixpkgs.nixlore.dev> <259473.patch.119714f57871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259473#discussion_r1359645432
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xssstate/default.nix b/pkgs/tools/X11/xssstate/default.nix
> @@ -4,29 +4,34 @@
> [...]
>  , libXScrnSaver
>  }:
> -stdenv.mkDerivation rec {
> +let
> +  version = "1.1-unstable-2022-09-24";
> +in
> +stdenv.mkDerivation {
>    pname = "xssstate";

I think we should convert this to finalAttrs instead.
