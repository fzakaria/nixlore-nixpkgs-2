From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rofimoji: install man page
Date: Wed, 23 Nov 2022 13:02:49 +0000
Message-ID: <202516.patch.3efbc1f9e58b@nixpkgs.nixlore.dev>
In-Reply-To: <202516@nixpkgs.nixlore.dev>
References: <202516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202516/commits/3efbc1f9e58b7ca4d8f1f258eb91f9fe84cdf429
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rofimoji/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/misc/rofimoji/default.nix b/pkgs/applications/misc/rofimoji/default.nix
index c28d1b7591b3..eca870ed2ad0 100644
--- a/pkgs/applications/misc/rofimoji/default.nix
+++ b/pkgs/applications/misc/rofimoji/default.nix
@@ -2,6 +2,7 @@
 , fetchFromGitHub
 , lib
 , python3
+, installShellFiles
 
 , waylandSupport ? true
 , x11Support ? true
@@ -28,6 +29,7 @@ buildPythonApplication rec {
 
   nativeBuildInputs = [
     python3.pkgs.poetry-core
+    installShellFiles
   ];
 
   # `rofi` and the `waylandSupport` and `x11Support` dependencies
@@ -42,6 +44,10 @@ buildPythonApplication rec {
     rm -rf extractors
   '';
 
+  postInstall = ''
+    installManPage src/picker/docs/rofimoji.1
+  '';
+
   meta = with lib; {
     description = "A simple emoji and character picker for rofi";
     homepage = "https://github.com/fdw/rofimoji";
