From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [22.05] wireshark: 3.6.5 -> 3.6.9
Date: Sat, 05 Nov 2022 13:11:30 +0000
Message-ID: <199697.patch.d9647f0eeb4b@nixpkgs.nixlore.dev>
In-Reply-To: <199697@nixpkgs.nixlore.dev>
References: <199697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199697/commits/d9647f0eeb4bd86dd740bbc85310a591cd7ba1a9
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2022-3725 and CVE-2022-3190.
https://www.wireshark.org/security/wnpa-sec-2022-07.html
https://www.wireshark.org/security/wnpa-sec-2022-06

https://www.wireshark.org/docs/relnotes/wireshark-3.6.9.html
https://www.wireshark.org/docs/relnotes/wireshark-3.6.8.html
https://www.wireshark.org/docs/relnotes/wireshark-3.6.7.html
https://www.wireshark.org/docs/relnotes/wireshark-3.6.6.html
---
 pkgs/applications/networking/sniffers/wireshark/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/sniffers/wireshark/default.nix b/pkgs/applications/networking/sniffers/wireshark/default.nix
index b74905586192..1263580000ac 100644
--- a/pkgs/applications/networking/sniffers/wireshark/default.nix
+++ b/pkgs/applications/networking/sniffers/wireshark/default.nix
@@ -11,7 +11,7 @@ assert withQt  -> qt5  != null;
 with lib;
 
 let
-  version = "3.6.5";
+  version = "3.6.9";
   variant = if withQt then "qt" else "cli";
 
 in stdenv.mkDerivation {
@@ -21,7 +21,7 @@ in stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://www.wireshark.org/download/src/all-versions/wireshark-${version}.tar.xz";
-    sha256 = "sha256-otdB1g/zUWE31LnzjNwH7uVKVuw2BG9MOv7mv7T26qE=";
+    sha256 = "sha256-b6148bwl2u/WRuN2ZAqfpj5XmEVgDr3Cr6CjQxPzb60=";
   };
 
   cmakeFlags = [
