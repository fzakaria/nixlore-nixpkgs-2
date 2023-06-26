From: "justinlime" <justinlime1999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Updated to newest version
Date: Mon, 26 Jun 2023 20:00:15 +0000
Message-ID: <239992.patch.61c9ea501476@nixpkgs.nixlore.dev>
In-Reply-To: <239992@nixpkgs.nixlore.dev>
References: <239992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239992/commits/61c9ea50147608d8f65757bf5c1bf678cccbd509
X-GitHub-Login: justinlime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/maxfetch/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/misc/maxfetch/default.nix b/pkgs/misc/maxfetch/default.nix
index 1c69d4e98aed..6f57c29359db 100644
--- a/pkgs/misc/maxfetch/default.nix
+++ b/pkgs/misc/maxfetch/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub,bash }:
+{ stdenv, lib, fetchFromGitHub,bash }:
 stdenv.mkDerivation rec {
   name = "maxfetch-${version}";
   version = "1.0";
@@ -6,8 +6,8 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "jobcmax";
     repo = "maxfetch";
-    rev = "6ef37bc7780221894d6daff118a4866cc846aed8";
-    sha256 = "sha256-9rw51wo01N/pKFOZjuX/onHJ0nODwSx5SCabpXE/JFc=";
+    rev = "574ba113e7cb6e99168f9aa43ef0e124607299dc";
+    sha256 = "sha256-gdKVoeT6PhB/j5X//ZbcIrAfUoP4LeZKF2LEK+6J8wk=";
   };
 
   nativeBuildInputs = [ ];
@@ -15,7 +15,6 @@ stdenv.mkDerivation rec {
 
   buildPhase = ''
     chmod +x maxfetch
-    sed -i '/uptime/d' maxfetch
   '';
 
   installPhase = ''
