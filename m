From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darling: unstable-2023-05-02 -> unstable-2023-05-14
Date: Tue, 16 May 2023 03:26:27 +0000
Message-ID: <232147.patch.5b6977e2f70d@nixpkgs.nixlore.dev>
In-Reply-To: <232147@nixpkgs.nixlore.dev>
References: <232147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232147/commits/5b6977e2f70d10eff32877d88bc4e753542c5091
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/darling/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/emulators/darling/default.nix b/pkgs/applications/emulators/darling/default.nix
index 988ca7964794..8924f979d6af 100644
--- a/pkgs/applications/emulators/darling/default.nix
+++ b/pkgs/applications/emulators/darling/default.nix
@@ -3,7 +3,6 @@
 , runCommandWith
 , writeShellScript
 , fetchFromGitHub
-, fetchpatch
 
 , freetype
 , libjpeg
@@ -107,14 +106,14 @@ let
   ];
 in stdenv.mkDerivation {
   pname = "darling";
-  version = "unstable-2023-05-02";
+  version = "unstable-2023-05-14";
 
   src = fetchFromGitHub {
     owner = "darlinghq";
     repo = "darling";
-    rev = "557e7e9dece394a3f623825679474457e5b64fd0";
+    rev = "dec20ddf3892ff35f0a688a047d8931faf4471c4";
     fetchSubmodules = true;
-    hash = "sha256-SOoLaV7wg33qRHPQXkdMvrY++CvoG85kwd6IU6DkYa0=";
+    hash = "sha256-ofoS+JiUhtTn9NPCsYyHXucWlxQ20D60wnNAM9GwdPg=";
   };
 
   outputs = [ "out" "sdk" ];
@@ -130,6 +129,9 @@ in stdenv.mkDerivation {
 
     substituteInPlace src/startup/CMakeLists.txt --replace SETUID ""
     substituteInPlace src/external/basic_cmds/CMakeLists.txt --replace SETGID ""
+
+    # https://github.com/darlinghq/darling-wtf/pull/3
+    rm src/external/WTF/darling/include/wtf/mac/AppKitCompatibilityDeclarations.h
   '';
 
   nativeBuildInputs = [
