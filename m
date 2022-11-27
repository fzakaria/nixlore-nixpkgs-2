From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moodle: reference nixos test in passthru.tests
Date: Sun, 27 Nov 2022 04:56:18 +0000
Message-ID: <203190.patch.2e0240c03212@nixpkgs.nixlore.dev>
In-Reply-To: <203190@nixpkgs.nixlore.dev>
References: <203190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203190/commits/2e0240c03212acf31b5f02132d9fabdc61b31d94
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 03694db503b7e1710813ef4e89751868ef7729b7)
---
 pkgs/servers/web-apps/moodle/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/moodle/default.nix b/pkgs/servers/web-apps/moodle/default.nix
index efaf274c0947..02bb13f5f7e3 100644
--- a/pkgs/servers/web-apps/moodle/default.nix
+++ b/pkgs/servers/web-apps/moodle/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, writeText, plugins ? [ ] }:
+{ lib, stdenv, fetchurl, writeText, plugins ? [ ], nixosTests }:
 
 let
   version = "4.0.5";
@@ -56,6 +56,10 @@ in stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru.tests = {
+    inherit (nixosTests) moodle;
+  };
+
   meta = with lib; {
     description =
       "Free and open-source learning management system (LMS) written in PHP";
