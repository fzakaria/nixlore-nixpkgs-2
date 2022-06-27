From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nali: add ldflags https://github.com/zu1k/nali/blob/master/Makefile
Date: Mon, 27 Jun 2022 05:58:52 +0000
Message-ID: <179295.patch.a5564c770004@nixpkgs.nixlore.dev>
In-Reply-To: <179295@nixpkgs.nixlore.dev>
References: <179295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179295/commits/a5564c77000469efce9c1e0a5d3e2b576611c13d
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/nali/default.nix | 1 +
 pkgs/top-level/all-packages.nix               | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/nali/default.nix b/pkgs/applications/networking/nali/default.nix
index f90ec3644c7c..c888f7dda71b 100644
--- a/pkgs/applications/networking/nali/default.nix
+++ b/pkgs/applications/networking/nali/default.nix
@@ -11,6 +11,7 @@ buildGoModule rec {
     sha256 = "sha256-7NUUX4hDwvMBBQvxiB7P/lNHKgxwOFObdD6DUd0vX5c=";
   };
 
+  ldflags = [ "-X 'github.com/zu1k/nali/internal/constant.Version=${version}'" "-w" "-s" ];
   vendorSha256 = "sha256-Ld5HehK5MnPwl6KtIl0b4nQRiXO4DjKVPL1iti/WBIQ=";
   subPackages = [ "." ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 479905388c34..a111dd7ae942 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28439,7 +28439,7 @@ with pkgs;
 
   nali = callPackage ../applications/networking/nali {
     buildGoModule = buildGo118Module;
-   };
+  };
 
   normalize = callPackage ../applications/audio/normalize { };
 
