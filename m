From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] firefox: use rustc.llvmPackages.stdenv with LLVM bintools, fix deadlock
Date: Sat, 13 Nov 2021 13:51:31 +0000
Message-ID: <145459.c968072014@nixpkgs.nixlore.dev>
In-Reply-To: <145459@nixpkgs.nixlore.dev>
References: <145459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145459#issuecomment-968072014
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current draft for a quick and simpler workaround:

```diff
diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index c99d1c10a12..e1ad8e030fc 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -109,9 +109,11 @@ let
 
   # When LTO for Darwin is fixed, the following will need updating as lld
   # doesn't work on it. For now it is fine since ltoSupport implies no Darwin.
+  # TODO(@sternenseemann): reintroduce lldClang and replace hack (see #142901)
   buildStdenv = if ltoSupport
-                then overrideCC stdenv llvmPackages.clangUseLLVM
-                else stdenv;
+                then overrideCC stdenv (llvmPackages.clang.override {
+                  inherit (llvmPackages) bintools;
+                }) else stdenv;
 
   # --enable-release adds -ffunction-sections & LTO that require a big amount of
   # RAM and the 32-bit memory space cannot handle that linking
```

Just started a build, fingers crossed…
