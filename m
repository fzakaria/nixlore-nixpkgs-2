From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] onionshare: allow using nix run
Date: Sat, 14 Nov 2020 21:53:34 +0000
Message-ID: <103844.patch.58e767c037be@nixpkgs.nixlore.dev>
In-Reply-To: <103844@nixpkgs.nixlore.dev>
References: <103844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103844/commits/58e767c037be91c420a0370e2d7f33bed5719947
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/onionshare/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/onionshare/default.nix b/pkgs/applications/networking/onionshare/default.nix
index f33259fafeeb..a695ad7ecde8 100644
--- a/pkgs/applications/networking/onionshare/default.nix
+++ b/pkgs/applications/networking/onionshare/default.nix
@@ -56,7 +56,7 @@ let
 
 in rec {
   onionshare = buildPythonApplication {
-    pname = "onionshare";
+    pname = "onionshare-cli";
     inherit version meta;
     src = "${src}/cli";
     patches = [
@@ -95,7 +95,7 @@ in rec {
   };
 
   onionshare-gui = buildPythonApplication {
-    pname = "onionshare-gui";
+    pname = "onionshare";
     inherit version meta;
     src = "${src}/desktop/src";
     patches = [
