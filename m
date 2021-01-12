From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] herbstluftwm 0.8.3 -> 0.9.1 + add tests
Date: Tue, 12 Jan 2021 12:46:45 +0000
Message-ID: <104920.rc555744475@nixpkgs.nixlore.dev>
In-Reply-To: <104920.rc554562204@nixpkgs.nixlore.dev>
References: <104920@nixpkgs.nixlore.dev> <104920.rc554562204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104920#discussion_r555744475
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/herbstluftwm/default.nix b/pkgs/applications/window-managers/herbstluftwm/default.nix
> @@ -1,24 +1,26 @@
>  { stdenv, fetchurl, cmake, pkgconfig, glib, libX11, libXext, libXinerama, libXrandr
> -, withDoc ? stdenv.buildPlatform == stdenv.targetPlatform, asciidoc ? null }:
> +, python3, xdotool, xorg, xterm, runtimeShell
> +, withDoc ? stdenv.buildPlatform == stdenv.targetPlatform, asciidoc ? null

> But what are you trying to prove?

That it is not required and your assertion does nothing and we can save those characters.

Also your option is broken and the package fails to compile when it is changed. That is not acceptable for a simple boolean option in a package.

> You'll get this error while doesNotExist is a false dependency. So things happens.

If asciidoc is not defined ninja will not build which is required in the dependency tree of this one. If it is null ninja will also fail. 

> not a good thing and is a loss of information

Having an option in inputs and the lib.optional is enough information for everyone to know that those packages are required if you want to enable that option.

> Could you just direct me to a discussion/PR/issue/comment/RFC stating that?

The github search is terrible and I will never find anything relevant in there. Assertion in packages are mostly useful when you have multiple options which can't be activated at once.

Packages that do it like this are mostly old and arguing that a lot of packages do it will never yield any change in this regard.
