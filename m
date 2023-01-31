From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-musicfox: init at 3.6.1
Date: Tue, 31 Jan 2023 08:47:12 +0000
Message-ID: <213399.rc1091614280@nixpkgs.nixlore.dev>
In-Reply-To: <213399.rc1091344361@nixpkgs.nixlore.dev>
References: <213399@nixpkgs.nixlore.dev> <213399.rc1091344361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213399#discussion_r1091614280
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/go-musicfox/default.nix b/pkgs/applications/audio/go-musicfox/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +, buildGoModule
> +, clangStdenv
> +, pkg-config
> +, alsa-lib
> +, flac
> +}:
> +
> +buildGoModule.override { stdenv = clangStdenv; } rec {

Heh, yeah. That's surprising that we do have `langObjC`, but don't have it used anywhere in the tree. The following hack makes the `go-musicfox` compile for me. Don't know if it actually runs.

```diff
--- a/pkgs/applications/audio/go-musicfox/default.nix
+++ b/pkgs/applications/audio/go-musicfox/default.nix
@@ -5,10 +5,11 @@
 , pkg-config
 , alsa-lib
 , flac
+, gobjc
 }:

 # gcc only supports objc on darwin
-buildGoModule.override { stdenv = clangStdenv; } rec {
+buildGoModule rec {
   pname = "go-musicfox";
   version = "3.6.1";

@@ -33,6 +34,7 @@ buildGoModule.override { stdenv = clangStdenv; } rec {

   nativeBuildInputs = [
     pkg-config
+    gobjc
   ];

   buildInputs = [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5bf8b93ac66..0ceb6502f9f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14546,6 +14546,14 @@ with pkgs;
     profiledCompiler = false;
   });

+  gobjc = wrapCC (gcc12.cc.override {
+    name = "gobjc";
+    langObjC = true;
+    langCC = false;
+    langC = false;
+    profiledCompiler = false;
+  });
+
   libgccjit = gcc.cc.override {
     name = "libgccjit";
     langFortran = false;
```
