From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] serenitylibc: rename to serenitylibcCross
Date: Sat, 13 Aug 2022 19:36:46 +0000
Message-ID: <186484.patch.531ae8438ebe@nixpkgs.nixlore.dev>
In-Reply-To: <186484@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484/commits/531ae8438ebea60e7bb5c3c129121e11cd3b9b5c
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 06cd3b73eaab..007977cb1150 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20976,7 +20976,7 @@ with pkgs;
     inherit (stdenv.targetPlatform) libc;
   in     if libc == "msvcrt" then targetPackages.windows.mingw_w64_headers or windows.mingw_w64_headers
     else if libc == "nblibc" then targetPackages.netbsdCross.headers or netbsdCross.headers
-    else if libc == "serenity" then targetPackages.serenitylibc.headers or serenitylibc.headers
+    else if libc == "serenity" then targetPackages.serenitylibcCross.headers or serenitylibcCross.headers
     else if libc == "libSystem" && stdenv.targetPlatform.isAarch64 then targetPackages.darwin.LibsystemCross or darwin.LibsystemCross
     else null;
 
@@ -20996,7 +20996,7 @@ with pkgs;
     else if name == "newlib-nano" then targetPackages.newlib-nanoCross or newlib-nanoCross
     else if name == "musl" then targetPackages.muslCross or muslCross
     else if name == "msvcrt" then targetPackages.windows.mingw_w64 or windows.mingw_w64
-    else if name == "serenity" then targetPackages.serenitylibc or serenitylibc
+    else if name == "serenity" then targetPackages.serenitylibcCross or serenitylibcCross
     else if name == "libSystem" then
       if stdenv.targetPlatform.useiOSPrebuilt
       then targetPackages.darwin.iosSdkPkgs.libraries or darwin.iosSdkPkgs.libraries
@@ -40879,7 +40879,8 @@ with pkgs;
     stdenv = crossLibcStdenv;
   };
 
-  serenitylibc = callPackage ../os-specific/serenity/libc.nix {
+  serenitylibc = callPackage ../os-specific/serenity/libc.nix { };
+  serenitylibcCross = callPackage ../os-specific/serenity/libc.nix {
     stdenv = crossLibcStdenv;
   };
 
