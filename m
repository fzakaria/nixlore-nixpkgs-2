From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ytt: set version
Date: Sun, 31 Jul 2022 07:15:36 +0000
Message-ID: <184154.patch.1ca70381190c@nixpkgs.nixlore.dev>
In-Reply-To: <184154@nixpkgs.nixlore.dev>
References: <184154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184154/commits/1ca70381190c014fa0a5d113442a82ea5d594d8f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ytt/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/ytt/default.nix b/pkgs/development/tools/ytt/default.nix
index 20ae25c56e33..ec8c0f46cf5c 100644
--- a/pkgs/development/tools/ytt/default.nix
+++ b/pkgs/development/tools/ytt/default.nix
@@ -12,6 +12,10 @@ buildGoModule rec {
 
   vendorSha256 = null;
 
+  ldflags = [
+    "-X github.com/vmware-tanzu/carvel-ytt/pkg/version.Version=${version}"
+  ];
+
   subPackages = [ "cmd/ytt" ];
 
   meta = with lib; {
