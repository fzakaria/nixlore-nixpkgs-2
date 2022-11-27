From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moodle: 3.11.6 -> 3.11.11
Date: Sun, 27 Nov 2022 01:19:11 +0000
Message-ID: <203160.patch.816af9f07acb@nixpkgs.nixlore.dev>
In-Reply-To: <203160@nixpkgs.nixlore.dev>
References: <203160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203160/commits/816af9f07acb9aec014b702ce83a30d5edf4e2e3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://moodledev.io/general/releases/3.11/3.11.7
https://moodledev.io/general/releases/3.11/3.11.8
https://moodledev.io/general/releases/3.11/3.11.9
https://moodledev.io/general/releases/3.11/3.11.10
https://moodledev.io/general/releases/3.11/3.11.11

Fixes: CVE-2022-30596, CVE-2022-30597, CVE-2022-30598, CVE-2022-30599,
       CVE-2022-30600, CVE-2022-35649, CVE-2022-35650, CVE-2022-35651,
       CVE-2022-35652, CVE-2022-35653, CVE-2022-0323, CVE-2022-2986,
       CVE-2022-40208, CVE-2022-40313, CVE-2022-40314, CVE-2022-40315,
       CVE-2022-40316, CVE-2021-23414, CVE-2022-45149, CVE-2022-45150,
       CVE-2022-45151, CVE-2022-45152
---
 pkgs/servers/web-apps/moodle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/moodle/default.nix b/pkgs/servers/web-apps/moodle/default.nix
index 77f02e7a78cd..4e5f1fa97a79 100644
--- a/pkgs/servers/web-apps/moodle/default.nix
+++ b/pkgs/servers/web-apps/moodle/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchurl, writeText, plugins ? [ ] }:
 
 let
-  version = "3.11.6";
+  version = "3.11.11";
   stableVersion = lib.concatStrings (lib.take 2 (lib.splitVersion version));
 
 in stdenv.mkDerivation rec {
@@ -10,7 +10,7 @@ in stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://download.moodle.org/stable${stableVersion}/${pname}-${version}.tgz";
-    sha256 = "sha256-g3qHYkxiXb18vJ23THUw8ej+s5SgIkJpmjQmmARwQhs=";
+    sha256 = "sha256-BZgJNzQs2KuhTs1JMpQGQ8B6eONGDewvG4PnE3xwVE8=";
   };
 
   phpConfig = writeText "config.php" ''
