From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yices: 2.6.3 -> 2.6.2
Date: Sat, 30 Oct 2021 10:24:12 +0000
Message-ID: <141541.rc739636116@nixpkgs.nixlore.dev>
In-Reply-To: <141541.rc739634263@nixpkgs.nixlore.dev>
References: <141541@nixpkgs.nixlore.dev> <141541.rc739634263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141541#discussion_r739636116
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/yices/default.nix b/pkgs/applications/science/logic/yices/default.nix
> @@ -25,12 +26,16 @@ stdenv.mkDerivation rec {
> [...]
>    installPhase = let
>      ver_XdotY = lib.versions.majorMinor version;
>    in ''
>        make install LDCONFIG=true
> +      # guard against packaging of unstable versions: they
> +      # have a soname of hext (not current) release.
> +      echo "Checking expected library version to be ${version}"
> +      [ -f $out/lib/libyices.so.${version} ]

```diff
diff --git a/pkgs/applications/science/logic/yices/default.nix b/pkgs/applications/science/logic/yices/default.nix
index c5fc3a73837..992d40d594a 100644
--- a/pkgs/applications/science/logic/yices/default.nix
+++ b/pkgs/applications/science/logic/yices/default.nix
@@ -30,13 +30,14 @@ stdenv.mkDerivation rec {
   # only installing the libyices.so.X.Y.Z file.
   installPhase = let
     ver_XdotY = lib.versions.majorMinor version;
+    inherit (stdenv.hostPlatform) extensions;
   in ''
       make install LDCONFIG=true
       # guard against packaging of unstable versions: they
       # have a soname of hext (not current) release.
       echo "Checking expected library version to be ${version}"
-      [ -f $out/lib/libyices.so.${version} ]
-      ln -sfr $out/lib/libyices.so.{${version},${ver_XdotY}}
+      [ -f $out/lib/libyices.${extensions.sharedLibrary}.${version} ]
+      ln -sfr $out/lib/libyices.${extensions.sharedLibrary}.{${version},${ver_XdotY}}
   '';
 
   meta = with lib; {

```

started this, but untested. Seems like this is incorrect because *I think* versioned libs are `libyices.${version}.dylib`…
