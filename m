From: "Finn Behrens" <me@kloenk.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] moodle: add passthru test
Date: Mon, 20 Sep 2021 07:34:23 +0000
Message-ID: <138616.patch.7599b27a89c8@nixpkgs.nixlore.dev>
In-Reply-To: <138616@nixpkgs.nixlore.dev>
References: <138616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138616/commits/7599b27a89c86a19d5d299b807b8803ed4deab05
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/moodle/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/moodle/default.nix b/pkgs/servers/web-apps/moodle/default.nix
index 626e0bf83cae..5a06f98de785 100644
--- a/pkgs/servers/web-apps/moodle/default.nix
+++ b/pkgs/servers/web-apps/moodle/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, writeText, plugins ? [ ] }:
+{ lib, stdenv, fetchurl, writeText, plugins ? [ ], nixosTests }:
 
 let
   version = "3.11.3";
@@ -52,6 +52,10 @@ in stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru.tests = {
+    inherit (nixosTests) moodle;
+  };
+
   meta = with lib; {
     description =
       "Free and open-source learning management system (LMS) written in PHP";
