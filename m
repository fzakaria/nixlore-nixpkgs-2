From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rbspy: add an update script
Date: Tue, 05 Jul 2022 04:52:52 +0000
Message-ID: <180197.patch.eed77024a3cd@nixpkgs.nixlore.dev>
In-Reply-To: <180197@nixpkgs.nixlore.dev>
References: <180197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180197/commits/eed77024a3cd7641f31116873024ca37c17151ab
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rbspy/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/tools/rbspy/default.nix b/pkgs/development/tools/rbspy/default.nix
index 4e7135233baa..42d97ceb991b 100644
--- a/pkgs/development/tools/rbspy/default.nix
+++ b/pkgs/development/tools/rbspy/default.nix
@@ -5,6 +5,7 @@
 , fetchpatch
 , ruby
 , which
+, nix-update-script
 }:
 rustPlatform.buildRustPackage rec {
   pname = "rbspy";
@@ -43,6 +44,10 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [ ruby which ];
 
+  passthru.updateScript = nix-update-script {
+    attrPath = pname;
+  };
+
   meta = with lib; {
     broken = (stdenv.isLinux && stdenv.isAarch64);
     homepage = "https://rbspy.github.io/";
