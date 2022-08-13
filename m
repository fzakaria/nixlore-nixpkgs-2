From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] serenity: unstable-2023-05-18 -> unstable-2023-06-27
Date: Sat, 13 Aug 2022 19:37:00 +0000
Message-ID: <186484.patch.290a330f36ab@nixpkgs.nixlore.dev>
In-Reply-To: <186484@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484/commits/290a330f36ab87c951d1a5e15db7ff39a189bb10
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last revision before major LLVM bump https://github.com/SerenityOS/serenity/pull/18522
---
 pkgs/os-specific/serenity/default.nix      | 7 +++----
 pkgs/os-specific/serenity/gen-libraries.py | 3 ++-
 pkgs/os-specific/serenity/libraries.nix    | 4 ++--
 3 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/serenity/default.nix b/pkgs/os-specific/serenity/default.nix
index 612d6a4419bf..3b6f0d03c3b9 100644
--- a/pkgs/os-specific/serenity/default.nix
+++ b/pkgs/os-specific/serenity/default.nix
@@ -6,9 +6,8 @@
 , patchelf
 }:
 let
-  rev = "0bbd9040efbe97850a18a49a9cea25498d727f13";
-
-  version = "unstable-2023-05-18";
+  rev = "1cc199d3657bfcfdb576d5fbdd786129c2dc3c63";
+  version = "unstable-2023-06-27";
 
   # Fetch Serenity source and patch shebangs
   src = buildPackages.stdenvNoCC.mkDerivation {
@@ -18,7 +17,7 @@ let
     src = buildPackages.fetchFromGitHub {
       owner = "SerenityOS";
       repo = "serenity";
-      sha256 = "ene8HLOtch4uGZ4nv61woDpRegRm9eLUl3n4V5jt0tA=";
+      sha256 = "gfXyDGlkFNvSk1MvFpW3hWr5GJuKLvQQoHXexcy464w=";
       inherit rev;
     };
 
diff --git a/pkgs/os-specific/serenity/gen-libraries.py b/pkgs/os-specific/serenity/gen-libraries.py
index 4c5d5cd48003..426199bb56ad 100755
--- a/pkgs/os-specific/serenity/gen-libraries.py
+++ b/pkgs/os-specific/serenity/gen-libraries.py
@@ -25,7 +25,8 @@ for name in library_names:
             name_to_path[name] = l
             path_stem_to_name[l.stem] = name
             found = True
-            break
+            if l.suffixes[0] == ".so":
+                break
     if not found:
         print(f"ERROR: library for {name} not found")
         exit(1)
diff --git a/pkgs/os-specific/serenity/libraries.nix b/pkgs/os-specific/serenity/libraries.nix
index 15227d60b659..53b9dc27d0e4 100644
--- a/pkgs/os-specific/serenity/libraries.nix
+++ b/pkgs/os-specific/serenity/libraries.nix
@@ -3,7 +3,7 @@
 { libraries }: with libraries;
 {
   LibArchive                = { inherit LibC LibCore; };
-  LibAudio                  = { inherit LibC LibCore LibIPC LibThreading LibUnicode; };
+  LibAudio                  = { inherit LibC LibCore LibCrypto LibIPC LibThreading LibUnicode; };
   LibC                      = { inherit LibSystem; };
   LibCMake                  = { inherit LibC LibSyntax; };
   LibCards                  = { inherit LibC LibConfig LibCore LibGUI LibGfx; };
@@ -67,7 +67,7 @@
   LibVideo                  = { inherit LibAudio LibC LibCore LibGfx LibIPC LibThreading; };
   LibVirtGPU                = { inherit LibC LibCore; };
   LibWasm                   = { inherit LibC LibCore LibJS; };
-  LibWeb                    = { inherit LibC LibCore LibCrypto LibGL LibGUI LibGemini LibGfx LibHTTP LibIDL LibIPC LibJS LibLocale LibMarkdown LibRegex LibSoftGPU LibSyntax LibTextCodec LibUnicode LibVideo LibWasm LibXML; };
+  LibWeb                    = { inherit LibAudio LibC LibCore LibCrypto LibGL LibGUI LibGemini LibGfx LibHTTP LibIDL LibIPC LibJS LibLocale LibMarkdown LibRegex LibSoftGPU LibSyntax LibTextCodec LibUnicode LibVideo LibWasm LibXML; };
   LibWebSocket              = { inherit LibC LibCore LibCrypto LibTLS; };
   LibWebView                = { inherit LibC LibCore LibFileSystemAccessClient LibGUI LibGfx LibIPC LibProtocol LibWeb; };
   LibX86                    = { inherit LibC; };
