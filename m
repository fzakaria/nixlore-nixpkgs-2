From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] herbstluftwm 0.8.3 -> 0.9.1 + add tests
Date: Mon, 11 Jan 2021 22:31:47 +0000
Message-ID: <104920.rc555382393@nixpkgs.nixlore.dev>
In-Reply-To: <104920.rc554562204@nixpkgs.nixlore.dev>
References: <104920@nixpkgs.nixlore.dev> <104920.rc554562204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104920#discussion_r555382393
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

> No, it is not syntactic sugar.

It is because it is not required. See how the darwin frameworks are handled on linux. Nothing of the frameworks evals on linux but trough the usage of lib.opional(s) we do not evaluate them.

> asciidoc ? null ensures the derivation can be evaluated even if asciidoc has not been found by callPackage

> defaulting asciidoc to null, so callPackage may not find it : this is not an error.

That is wrong. The variable only needs to be defined. It can even be defined to null and evaluating won't fail.

I even gave this a try but a dependency (ninja) wouldn't build with it but it evaluated.

> When asciidoc is not needed we must not enforce this false dependency.

This is only true if doc is build. Otherwise nothing happens. asciidoc is only build and used by your package if withDoc is true. If it is nill or false and I removed all your extra code around it, it is still not building asciidoc for herbstluftwm.

> ensuring we actually have asciidoc only when needed, with an assertion.

That is not the case. Right now you are checking that asciidoc is not null. lib.optional(s) is required to no build something if it is not required.

If it would be null than you couldn't build herbstluftwm at all because ninja would fail to build. This proves you did not properly test this flag.

> I agree that, in this specific case and for now, asciidoc is overridden in all-packages.nix anyway.

It is not overwritten but the inputs is assigned a different version. It does not influence any of the things in here and makes no difference.

> This is a common pattern in nixpkgs and it makes sense.

It is a relic of the past and in most places we could remove it without any impact. It is not required and removing it would clean up some packages by a lot.

----------------------------------------------------------------------------

To prove my point I build this PR with the below diff without any eval errors:

```diff
diff --git a/pkgs/applications/window-managers/herbstluftwm/default.nix b/pkgs/applications/window-managers/herbstluftwm/default.nix
index 17a9784a339..ab5280d9686 100644
--- a/pkgs/applications/window-managers/herbstluftwm/default.nix
+++ b/pkgs/applications/window-managers/herbstluftwm/default.nix
@@ -1,14 +1,10 @@
 { stdenv, fetchurl, cmake, pkgconfig, python3, glib, libX11, libXext, libXinerama, libXrandr
 , xdotool, xorgserver, xsetroot, xterm, runtimeShell
-, withDoc ? stdenv.buildPlatform == stdenv.targetPlatform, asciidoc ? null
+, withDoc ? false
 , nixosTests }:
 
-# Doc generation is disabled by default when cross compiling because asciidoc
-# dependency is broken when cross compiling for now
-
-assert withDoc -> asciidoc != null;
-
 stdenv.mkDerivation rec {
+  asciidoc = null;
   pname = "herbstluftwm";
   version = "0.9.1";
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fa9f0fe1de5..1eb4686fae1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22164,7 +22164,6 @@ in
   herbe = callPackage ../applications/misc/herbe { };
 
   herbstluftwm = callPackage ../applications/window-managers/herbstluftwm {
-    asciidoc = asciidoc-full;
   };
 
   hercules = callPackage ../applications/virtualization/hercules { };
```

But it failed to build because the the doc tests ``../tests/test_doc.py`` failed.

So please accept my suggestions and fix the flag you wanted to introduce because right now it is broken.
