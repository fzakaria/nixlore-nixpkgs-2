From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ssm-session-manager-plugin: refactor
Date: Sun, 18 Jun 2023 00:59:04 +0000
Message-ID: <238342.patch.5b788a0c3788@nixpkgs.nixlore.dev>
In-Reply-To: <238342@nixpkgs.nixlore.dev>
References: <238342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238342/commits/5b788a0c3788fa82d63d46aebde98bfa23fd306f
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cluster/ssm-session-manager-plugin/default.nix       | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/cluster/ssm-session-manager-plugin/default.nix b/pkgs/applications/networking/cluster/ssm-session-manager-plugin/default.nix
index fb0482bf2c74..069fd056b62a 100644
--- a/pkgs/applications/networking/cluster/ssm-session-manager-plugin/default.nix
+++ b/pkgs/applications/networking/cluster/ssm-session-manager-plugin/default.nix
@@ -1,10 +1,9 @@
-{ stdenv
-, lib
+{ lib
 , fetchFromGitHub
-, buildGo120Package
+, buildGoPackage
 }:
 
-buildGo120Package rec {
+buildGoPackage rec {
   pname = "ssm-session-manager-plugin";
   version = "1.2.463.0";
 
@@ -14,7 +13,7 @@ buildGo120Package rec {
     owner = "aws";
     repo = "session-manager-plugin";
     rev = version;
-    sha256 = "sha256-0n7/3CAPf+ioSE041Zik9xeHt5qtrdHotJjBWhizExo=";
+    hash = "sha256-0n7/3CAPf+ioSE041Zik9xeHt5qtrdHotJjBWhizExo=";
   };
 
   postPatch = ''
