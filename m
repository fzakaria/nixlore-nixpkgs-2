From: "Benno Bielmeier" <nix@bbenno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] whatsapp-chat-exporter: remove options
Date: Fri, 19 May 2023 00:31:31 +0000
Message-ID: <232720.patch.a043fafe3dae@nixpkgs.nixlore.dev>
In-Reply-To: <232720@nixpkgs.nixlore.dev>
References: <232720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232720/commits/a043fafe3dae61a7a2b6805539263834c21421d2
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/whatsapp-chat-exporter/default.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/tools/misc/whatsapp-chat-exporter/default.nix b/pkgs/tools/misc/whatsapp-chat-exporter/default.nix
index a46273a99341..e6d2f7af0b7b 100644
--- a/pkgs/tools/misc/whatsapp-chat-exporter/default.nix
+++ b/pkgs/tools/misc/whatsapp-chat-exporter/default.nix
@@ -1,11 +1,6 @@
 { lib
 , python3Packages
 , fetchFromGitHub
-
-, withEncryptedAndroid ? false
-, withCrypt12 ? false
-, withCrypt14 ? false
-, withCrypt15 ? false
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -23,11 +18,8 @@ python3Packages.buildPythonApplication rec {
   propagatedBuildInputs = with python3Packages; [
     bleach
     jinja2
-  ] ++ lib.optionals (withEncryptedAndroid || withCrypt15) [
     pycryptodome
     javaobj-py3
-  ] ++ lib.optionals (withCrypt12 || withCrypt14) [
-    pycryptodome
   ];
 
   meta = with lib; {
