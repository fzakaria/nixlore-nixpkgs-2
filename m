From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lowdown: add nix to passthru.tests
Date: Sun, 30 Apr 2023 11:09:53 +0000
Message-ID: <229102.patch.0c7e928f3bbf@nixpkgs.nixlore.dev>
In-Reply-To: <229102@nixpkgs.nixlore.dev>
References: <229102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229102/commits/0c7e928f3bbf38dfb4bb0066a324ac3a6132eef4
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/lowdown/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/typesetting/lowdown/default.nix b/pkgs/tools/typesetting/lowdown/default.nix
index e23173fdd3c3..bc60f8a33cab 100644
--- a/pkgs/tools/typesetting/lowdown/default.nix
+++ b/pkgs/tools/typesetting/lowdown/default.nix
@@ -1,6 +1,8 @@
 { lib, stdenv, fetchurl, fixDarwinDylibNames, which
 , enableShared ? !(stdenv.hostPlatform.isStatic)
 , enableStatic ? stdenv.hostPlatform.isStatic
+# for passthru.tests
+, nix
 }:
 
 stdenv.mkDerivation rec {
@@ -69,6 +71,11 @@ stdenv.mkDerivation rec {
   doCheck = true;
   checkTarget = "regress";
 
+  passthru.tests = {
+    # most important consumer in nixpkgs
+    inherit nix;
+  };
+
   meta = with lib; {
     homepage = "https://kristaps.bsd.lv/lowdown/";
     description = "Simple markdown translator";
