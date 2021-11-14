From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blitz: fix build for darwin
Date: Sun, 14 Nov 2021 04:56:53 +0000
Message-ID: <145854.rc748798042@nixpkgs.nixlore.dev>
In-Reply-To: <145854@nixpkgs.nixlore.dev>
References: <145854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145854#discussion_r748798042
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/blitz/patch/0001-fix-configure-script-to-detect-boost-dylib-files.patch b/pkgs/development/libraries/blitz/patch/0001-fix-configure-script-to-detect-boost-dylib-files.patch
> @@ -0,0 +1,25 @@
> +From 6456ee7b0185c1edac327f2504efc3037fc578e2 Mon Sep 17 00:00:00 2001

No need to patch the configure script.
```diff
diff --git a/pkgs/development/libraries/blitz/default.nix b/pkgs/development/libraries/blitz/default.nix
index 0b06bfd6483..08991d2b98d 100644
--- a/pkgs/development/libraries/blitz/default.nix
+++ b/pkgs/development/libraries/blitz/default.nix
@@ -45,6 +45,9 @@ stdenv.mkDerivation rec {
     ++ optional enableSerialization "--enable-serialization"
     ++ optional stdenv.is64bit "--enable-64bit";
 
+  # skip broken library name detection
+  ax_boost_user_serialization_lib = lib.optionalString stdenv.isDarwin "boost_serialization";
+
   enableParallelBuilding = true;
 
   inherit doCheck;
```
