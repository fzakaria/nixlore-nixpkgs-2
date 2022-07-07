From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nali: 0.4.2 -> 0.4.8
Date: Thu, 07 Jul 2022 10:03:39 +0000
Message-ID: <180481.patch.dbab37a0a7b6@nixpkgs.nixlore.dev>
In-Reply-To: <180481@nixpkgs.nixlore.dev>
References: <180481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180481/commits/dbab37a0a7b62366c6e1bf42195d3d3063e8bc85
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/nali/default.nix | 7 ++++---
 pkgs/top-level/all-packages.nix               | 2 +-
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/nali/default.nix b/pkgs/applications/networking/nali/default.nix
index f90ec3644c7c..04e44c992842 100644
--- a/pkgs/applications/networking/nali/default.nix
+++ b/pkgs/applications/networking/nali/default.nix
@@ -2,16 +2,17 @@
 
 buildGoModule rec {
   pname = "nali";
-  version = "0.4.2";
+  version = "0.4.8";
 
   src = fetchFromGitHub {
     owner = "zu1k";
     repo = "nali";
     rev = "v${version}";
-    sha256 = "sha256-7NUUX4hDwvMBBQvxiB7P/lNHKgxwOFObdD6DUd0vX5c=";
+    sha256 = "sha256-91y+k/IFi66xIHbO6URYKSSEdWPg+h/DVu4BV50+Q7g=";
   };
 
-  vendorSha256 = "sha256-Ld5HehK5MnPwl6KtIl0b4nQRiXO4DjKVPL1iti/WBIQ=";
+  ldflags = [ "-X 'github.com/zu1k/nali/internal/constant.Version=${version}'" "-w" "-s" ];
+  vendorSha256 = "sha256-ghbPHgMNV5sgVhp2f0RXblBknYLYzDqZ4F9odl7YeKk=";
   subPackages = [ "." ];
 
   meta = with lib; {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5092e04fe974..b717d80122dc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28714,7 +28714,7 @@ with pkgs;
 
   nali = callPackage ../applications/networking/nali {
     buildGoModule = buildGo118Module;
-   };
+  };
 
   normalize = callPackage ../applications/audio/normalize { };
 
