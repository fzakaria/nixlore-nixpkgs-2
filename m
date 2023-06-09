From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] browserpass: add testVersion
Date: Fri, 09 Jun 2023 12:00:06 +0000
Message-ID: <236831.patch.0872ec4cb19a@nixpkgs.nixlore.dev>
In-Reply-To: <236831@nixpkgs.nixlore.dev>
References: <236831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236831/commits/0872ec4cb19a144bd61e2d9786178848a7720336
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 61c98374255d4604fc99e124cc68b3559117b7bf)
---
 pkgs/tools/security/browserpass/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/security/browserpass/default.nix b/pkgs/tools/security/browserpass/default.nix
index 96eea7c1e22f..73c40a718c28 100644
--- a/pkgs/tools/security/browserpass/default.nix
+++ b/pkgs/tools/security/browserpass/default.nix
@@ -5,6 +5,8 @@
 , gnupg
 , makeWrapper
 , autoPatchelfHook
+, testers
+, browserpass
 }:
 
 buildGoModule rec {
@@ -56,6 +58,11 @@ buildGoModule rec {
     ln -s $out/lib/browserpass/hosts/firefox/*.json $out/lib/mozilla/native-messaging-hosts
   '';
 
+  passthru.tests.version = testers.testVersion {
+    package = browserpass;
+    command = "browserpass --version";
+  };
+
   meta = with lib; {
     description = "Browserpass native client app";
     homepage = "https://github.com/browserpass/browserpass-native";
