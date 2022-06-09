From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moodle: 3.11.6 -> 4.0.1
Date: Thu, 09 Jun 2022 15:45:04 +0000
Message-ID: <177052.patch.2f6f3c5a94a2@nixpkgs.nixlore.dev>
In-Reply-To: <177052@nixpkgs.nixlore.dev>
References: <177052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177052/commits/2f6f3c5a94a22c6effd43deb89b5e14cc0e8bfac
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/moodle/default.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/web-apps/moodle/default.nix b/pkgs/servers/web-apps/moodle/default.nix
index 77f02e7a78cd..2e671a997253 100644
--- a/pkgs/servers/web-apps/moodle/default.nix
+++ b/pkgs/servers/web-apps/moodle/default.nix
@@ -1,8 +1,12 @@
-{ lib, stdenv, fetchurl, writeText, plugins ? [ ] }:
+{ lib, stdenv, fetchurl, writeText, nixosTests, plugins ? [ ] }:
 
 let
-  version = "3.11.6";
-  stableVersion = lib.concatStrings (lib.take 2 (lib.splitVersion version));
+  version = "4.0.1";
+  versionParts = lib.take 2 (lib.splitVersion version);
+  # 4.2 -> 402, 3.11 -> 311
+  stableVersion = lib.removePrefix "0" (lib.concatMapStrings
+    (p: if (lib.toInt p) < 10 then (lib.concatStrings ["0" p]) else p)
+    versionParts);
 
 in stdenv.mkDerivation rec {
   pname = "moodle";
@@ -10,7 +14,8 @@ in stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://download.moodle.org/stable${stableVersion}/${pname}-${version}.tgz";
-    sha256 = "sha256-g3qHYkxiXb18vJ23THUw8ej+s5SgIkJpmjQmmARwQhs=";
+    #sha256 = "sha256-w4p9dse4Bvwcus7n/YNbH4+ZMtATMvxFzExbeoEtyUA=";
+    sha256 = "sha256-En87e5rVlQgvTRSzGzKSZP2zWDO5eUOMsinIJ8FcoV8=";
   };
 
   phpConfig = writeText "config.php" ''
@@ -19,6 +24,10 @@ in stdenv.mkDerivation rec {
     ?>
   '';
 
+  passthru.tests = {
+    test = nixosTests.moodle;
+  };
+
   installPhase = ''
     runHook preInstall
 
