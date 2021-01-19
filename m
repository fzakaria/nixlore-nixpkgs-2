From: =?utf-8?q?Anders_Christiansen_S=C3=B8rby?= <anders@sorby.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Use fetchFromGitHub
Date: Tue, 19 Jan 2021 20:26:42 +0000
Message-ID: <110012.patch.49b4917e6b28@nixpkgs.nixlore.dev>
In-Reply-To: <110012@nixpkgs.nixlore.dev>
References: <110012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110012/commits/49b4917e6b284fc344ec2415d9c17c022640c838
X-GitHub-Login: Anderssorby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/itch/default.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/games/itch/default.nix b/pkgs/games/itch/default.nix
index 3937cf7cb70d..ccbe89778338 100644
--- a/pkgs/games/itch/default.nix
+++ b/pkgs/games/itch/default.nix
@@ -1,5 +1,5 @@
 { stdenv
-, fetchurl
+, fetchFromGitHub
 , go
 , nodejs
 , pkg-config
@@ -7,14 +7,18 @@
 , makeDesktopItem
 , glib
 }:
-
+let
+  lib = stdenv.lib;
+in
 stdenv.mkDerivation rec {
   pname = "itch-setup";
   version = "1.24.0";
 
-  src = fetchurl {
-    url = "https://github.com/itchio/itch-setup/archive/${version}.tar.gz";
-    sha256 = "1fwjg5wiyf0rjnwcxabyk05q1k8k6hj53vh1q2xz49y4fwq9sv1i";
+  src = fetchFromGitHub {
+    owner = "itchio";
+    repo = "itch-setup";
+    rev = "v${version}";
+    sha256 = "1bsv6ifmcarzhnl76h0rzvgwyj6gm7ypnqb5qv2dkj50bgrrkwp3";
   };
 
   buildInputs = [
@@ -50,5 +54,7 @@ stdenv.mkDerivation rec {
     description =
       "A desktop application that you can download and run games from itch.io with.";
     license = licenses.mit;
+    platforms = ["x86_64-linux"];
+    maintainers = [];
   };
 }
