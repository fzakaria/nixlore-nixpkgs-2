From: "Jakob Hagl" <jakob.hagl@hellothere.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] nzyme: add maintainer
Date: Wed, 13 Oct 2021 10:01:35 +0000
Message-ID: <141480.patch.b33c8d8cf401@nixpkgs.nixlore.dev>
In-Reply-To: <141480@nixpkgs.nixlore.dev>
References: <141480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141480/commits/b33c8d8cf401aa6cb58c5e225122771b67ddbb7d
X-GitHub-Login: Jakobu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/nzyme/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/nzyme/default.nix b/pkgs/servers/web-apps/nzyme/default.nix
index 1986653e1e84..ee7b2bbe0e19 100644
--- a/pkgs/servers/web-apps/nzyme/default.nix
+++ b/pkgs/servers/web-apps/nzyme/default.nix
@@ -1,7 +1,7 @@
 # a simple derivation for nyzme, a wIDS for the raspberry pi
 
 
-{ stdenv, fetchurl, jre }:
+{ stdenv, lib, fetchurl, jre }:
 stdenv.mkDerivation rec {
     name = "nzyme-${version}";
     version = "1.1.1";
@@ -19,7 +19,8 @@ stdenv.mkDerivation rec {
 
     meta = {
         homepage = "https://www.nzyme.org/";
-        description = "The nzyme project uses WiFi adapters in monitor mode to scan the frequencies for suspicious behavior, specifically rogue access points and known WiFi attack platforms.";
+        description = "A program to detect attacks against wireless networks";
         license = stdenv.lib.licenses.sspl;
+        maintainers = with lib.maintainers; [ jakobu5 ];
     };
 }
