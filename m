From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Evolution etesync
Date: Mon, 25 Apr 2022 12:07:45 +0000
Message-ID: <130686.rc857555215@nixpkgs.nixlore.dev>
In-Reply-To: <130686.patch.7f4f37a0e2b4@nixpkgs.nixlore.dev>
References: <130686@nixpkgs.nixlore.dev> <130686.patch.7f4f37a0e2b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130686#discussion_r857555215
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libetebase/default.nix b/pkgs/development/libraries/libetebase/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    openssl
> +  ];
> +
> +  checkInputs = with rustPlatform; [
> +    cargoCheckHook
> +  ];
> +
> +  installFlags = [ "PREFIX=$out" ];

You cannot use shell variable syntax in `installFlags`, make will not be able to interpolate them. You either need to use Makefile syntax `$(out)`, or a Nix placeholder.

You also need to use `makeFlags` since otherwise an incorrect `PREFIX` will be stored in the `.pc` file, making Evolution fail to find the header.

```patch
--- a/pkgs/applications/networking/mailreaders/evolution/evolution-etesync/default.nix
+++ b/pkgs/applications/networking/mailreaders/evolution/evolution-etesync/default.nix
@@ -34,7 +34,6 @@ stdenv.mkDerivation rec {
     gettext
     intltool
     pkg-config
-    autoPatchelfHook
   ];
 
   buildInputs = [
diff --git a/pkgs/development/libraries/libetebase/default.nix b/pkgs/development/libraries/libetebase/default.nix
index aff75edabd7..335843324b9 100644
--- a/pkgs/development/libraries/libetebase/default.nix
+++ b/pkgs/development/libraries/libetebase/default.nix
@@ -37,12 +37,12 @@ stdenv.mkDerivation rec {
     cargoCheckHook
   ];
 
-  installFlags = [ "PREFIX=$out" ];
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+  ];
 
   postInstall = ''
-    # For references in evolution-etesync
-    mkdir -p $out/include
-    ln -s $out/include/etebase/etebase.h $out/include/etebase.h
+    # Install symlink matching soname
     ln -s $out/lib/libetebase.so $out/lib/libetebase.so.0
   '';
 
```
