From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] p11-kit: use mesonEmulatorHook for cross compilation
Date: Mon, 24 Jul 2023 00:51:55 +0000
Message-ID: <245124.patch.64fe5a97f193@nixpkgs.nixlore.dev>
In-Reply-To: <245124@nixpkgs.nixlore.dev>
References: <245124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245124/commits/64fe5a97f1938c3883273444f2e4252a3448a71e
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/p11-kit/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/p11-kit/default.nix b/pkgs/development/libraries/p11-kit/default.nix
index 11499231007f..1d089774cc67 100644
--- a/pkgs/development/libraries/p11-kit/default.nix
+++ b/pkgs/development/libraries/p11-kit/default.nix
@@ -9,6 +9,7 @@
 , docbook-xsl-nons
 , docbook_xml_dtd_43
 , gettext
+, mesonEmulatorHook
 , libffi
 , libintl
 }:
@@ -37,6 +38,8 @@ stdenv.mkDerivation rec {
     docbook-xsl-nons
     docbook_xml_dtd_43
     gettext
+  ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    mesonEmulatorHook
   ];
 
   buildInputs = [
