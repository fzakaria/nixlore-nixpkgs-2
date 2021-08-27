From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] haxe: update, add tests; hxcpp: build static executables
Date: Fri, 27 Aug 2021 20:20:51 +0000
Message-ID: <135894.rc697698191@nixpkgs.nixlore.dev>
In-Reply-To: <135894.rc697693057@nixpkgs.nixlore.dev>
References: <135894@nixpkgs.nixlore.dev> <135894.rc697693057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135894#discussion_r697698191
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -237,7 +237,8 @@ let
>        })] ++ overlays;
>        crossOverlays = [ (import ./static.nix) ];
>      } // lib.optionalAttrs stdenv.hostPlatform.isLinux {
> -      crossSystem = {
> +      ${if stdenv.hostPlatform == stdenv.buildPlatform
> +        then "localSystem" else "crossSystem"} = {

and it looks like it broke ofborg :(
