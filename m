From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] honk: add `passthru.tests`
Date: Thu, 17 Aug 2023 16:16:56 +0000
Message-ID: <249765.patch.fcef652da821@nixpkgs.nixlore.dev>
In-Reply-To: <249765@nixpkgs.nixlore.dev>
References: <249765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249765/commits/fcef652da8210d753f85acaf0afb569be4cc40e4
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/honk/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/honk/default.nix b/pkgs/servers/honk/default.nix
index 8b968dc49eea..5c342fd24a02 100644
--- a/pkgs/servers/honk/default.nix
+++ b/pkgs/servers/honk/default.nix
@@ -3,6 +3,7 @@
 , fetchurl
 , sqlite
 , installShellFiles
+, nixosTests
 }:
 
 buildGoModule rec {
@@ -49,6 +50,10 @@ buildGoModule rec {
     mv views $out/share/${pname}
   '';
 
+  passthru.tests = {
+    inherit (nixosTests) honk;
+  };
+
   meta = {
     changelog = "https://humungus.tedunangst.com/r/honk/v/v${version}/f/docs/changelog.txt";
     description = "An ActivityPub server with minimal setup and support costs.";
