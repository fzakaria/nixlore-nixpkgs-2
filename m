From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonobus: init at 1.6.2
Date: Thu, 02 Mar 2023 15:59:13 +0000
Message-ID: <211341.rc1123333850@nixpkgs.nixlore.dev>
In-Reply-To: <211341.rc1118123449@nixpkgs.nixlore.dev>
References: <211341@nixpkgs.nixlore.dev> <211341.rc1118123449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211341#discussion_r1123333850
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sonobus/default.nix b/pkgs/applications/audio/sonobus/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    curl
> +    gtk3
> +    webkitgtk
> +  ];
> +
> +  # To add the libraries to the rpath, needed or the program segfaults
> +  NIX_LDFLAGS = "-rpath ${lib.makeLibraryPath buildInputs}";
> +  dontPatchELF = true;

This is the diff. I keep forgetting that `autoPatchelfHook` automates this so it's actually pretty simple

```diff
diff --git a/pkgs/applications/audio/sonobus/default.nix b/pkgs/applications/audio/sonobus/default.nix
index 26c6a0f0504..da82fcc5a86 100644
--- a/pkgs/applications/audio/sonobus/default.nix
+++ b/pkgs/applications/audio/sonobus/default.nix
@@ -2,6 +2,7 @@
 , pkg-config
 , stdenv
 , fetchFromGitHub
+, autoPatchelfHook
 , alsa-lib
 , cmake
 , freetype
@@ -31,6 +32,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
+    autoPatchelfHook
     cmake
     pkg-config
   ];
@@ -38,12 +40,6 @@ stdenv.mkDerivation rec {
   buildInputs = [
     alsa-lib
     freetype
-    libGL
-    libX11
-    libXcursor
-    libXext
-    libXinerama
-    libXrandr
     libjack2
     libopus
     curl
@@ -51,9 +47,14 @@ stdenv.mkDerivation rec {
     webkitgtk
   ];
 
-  # To add the libraries to the rpath, needed or the program segfaults
-  NIX_LDFLAGS = "-rpath ${lib.makeLibraryPath buildInputs}";
-  dontPatchELF = true;
+  runtimeDependencies = [
+    libGL
+    libX11
+    libXcursor
+    libXext
+    libXinerama
+    libXrandr
+  ];
 
   postPatch = lib.optionalString (stdenv.isLinux) ''
     # needs special setup on Linux, dunno if it can work on Darwin
```

Edit: Surprisingly it looks like `autoPatchelfHook` made the closure size a tad smaller than a wrapper would:

```
[nix-shell:~/.cache/nixpkgs-review/pr-211341/nixpkgs]$ nix path-info -Sh /nix/store/kl3yz96nqn0g1q6nlmxyzz1if16c311v-sonobus-1.6.2
/nix/store/kl3yz96nqn0g1q6nlmxyzz1if16c311v-sonobus-1.6.2	  95.6M
```
