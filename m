From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/50] gitjacker: fix build on aarch64-darwin
Date: Wed, 02 Nov 2022 22:48:49 +0000
Message-ID: <199243.patch.8635067df3e2@nixpkgs.nixlore.dev>
In-Reply-To: <199243@nixpkgs.nixlore.dev>
References: <199243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199243/commits/8635067df3e278c259e13237a92eabe255c64ea6
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gitjacker/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/gitjacker/default.nix b/pkgs/tools/security/gitjacker/default.nix
index 14d9ab9ccfa2..f53c94d15727 100644
--- a/pkgs/tools/security/gitjacker/default.nix
+++ b/pkgs/tools/security/gitjacker/default.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , git
 , stdenv
+, updateGolangSysHook
 }:
 
 buildGoModule rec {
@@ -16,7 +17,11 @@ buildGoModule rec {
     sha256 = "sha256-rEn9FpcRfEt2yGepIPEAO9m8JeVb+nMhYMBWhC/barc=";
   };
 
-  vendorSha256 = null;
+  deleteVendor = true;
+
+  vendorSha256 = "sha256-+wjeKXOxKKDdD3AcEZsmPq+9fKRLEawUbpDFiJfgrjM=";
+
+  nativeBuildInputs = [ updateGolangSysHook ];
 
   propagatedBuildInputs = [ git ];
 
