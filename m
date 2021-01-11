From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] herbstluftwm 0.8.3 -> 0.9.1 + add tests
Date: Mon, 11 Jan 2021 18:22:35 +0000
Message-ID: <104920.rc555250245@nixpkgs.nixlore.dev>
In-Reply-To: <104920.rc554562204@nixpkgs.nixlore.dev>
References: <104920@nixpkgs.nixlore.dev> <104920.rc554562204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104920#discussion_r555250245
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/herbstluftwm/default.nix b/pkgs/applications/window-managers/herbstluftwm/default.nix
> @@ -1,24 +1,26 @@
>  { stdenv, fetchurl, cmake, pkgconfig, glib, libX11, libXext, libXinerama, libXrandr
> -, withDoc ? stdenv.buildPlatform == stdenv.targetPlatform, asciidoc ? null }:
> +, python3, xdotool, xorg, xterm, runtimeShell
> +, withDoc ? stdenv.buildPlatform == stdenv.targetPlatform, asciidoc ? null

No, it is not syntactic sugar. The semantic differs. `asciidoc ? null` ensures the derivation can be evaluated *even* if asciidoc has not been found by `callPackage`. When asciidoc is not needed we must not enforce this false dependency. Thus the common pattern is :
- defaulting asciidoc to `null`, so `callPackage` may not find it : this is not an error.
- ensuring we actually have asciidoc *only* when needed, with an assertion.
(I agree that, in this specific case and *for now*, asciidoc is overridden in all-packages.nix anyway.)
This is a common pattern in nixpkgs and it makes sense.
