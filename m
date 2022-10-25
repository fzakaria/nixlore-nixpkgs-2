From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] svtplay-dl: update formatting and float version
Date: Tue, 25 Oct 2022 20:03:07 +0000
Message-ID: <197786.patch.81fedfce1492@nixpkgs.nixlore.dev>
In-Reply-To: <197786@nixpkgs.nixlore.dev>
References: <197786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197786/commits/81fedfce14929ce2be91ef1175a3be33c1e8a3b2
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/svtplay-dl/default.nix | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/svtplay-dl/default.nix b/pkgs/tools/misc/svtplay-dl/default.nix
index 77585db9cac7..0e1a3cfebd8b 100644
--- a/pkgs/tools/misc/svtplay-dl/default.nix
+++ b/pkgs/tools/misc/svtplay-dl/default.nix
@@ -1,5 +1,13 @@
-{ lib, stdenv, fetchFromGitHub, makeWrapper, python3Packages, perl, zip
-, gitMinimal, ffmpeg }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, makeWrapper
+, python3Packages
+, perl
+, zip
+, gitMinimal
+, ffmpeg
+}:
 
 let
 
@@ -7,10 +15,14 @@ let
     python pytest nose cryptography pyyaml requests mock requests-mock
     python-dateutil setuptools;
 
-in stdenv.mkDerivation rec {
-  pname = "svtplay-dl";
   version = "4.14";
 
+in
+
+stdenv.mkDerivation rec {
+  pname = "svtplay-dl";
+  inherit version;
+
   src = fetchFromGitHub {
     owner = "spaam";
     repo = "svtplay-dl";
