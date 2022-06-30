From: "Romanos Skiadas" <rom.skiad@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] addlicense: 1.0.0 -> unstable-2021-04-22
Date: Thu, 30 Jun 2022 03:55:47 +0000
Message-ID: <179666.patch.873d7f1f18e4@nixpkgs.nixlore.dev>
In-Reply-To: <179666@nixpkgs.nixlore.dev>
References: <179666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179666/commits/873d7f1f18e4a3e6689a210bc259ad863e387d3b
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of carrying unreleased go1.18 patches,
use the latest commit from github.
---
 pkgs/tools/misc/addlicense/default.nix | 6 +++---
 pkgs/top-level/all-packages.nix        | 4 +++-
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/addlicense/default.nix b/pkgs/tools/misc/addlicense/default.nix
index 2a72f53d671b..7980185bca42 100644
--- a/pkgs/tools/misc/addlicense/default.nix
+++ b/pkgs/tools/misc/addlicense/default.nix
@@ -5,13 +5,13 @@
 
 buildGoModule rec {
   pname = "addlicense";
-  version = "1.0.0";
+  version = "unstable-2021-04-22";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "addlicense";
-    rev = "v${version}";
-    sha256 = "sha256-Nv7Az3TDtd1P/QWjH92otSV9rIrc2l/mTbGUXhODi7Q=";
+    rev = "13e73a7f8fcb5696256b6a7b7addabf1070ad4b9";
+    sha256 = "sha256-UiJaTWCBup/Ub9NZIvkb67TvcUllV/AmYAKVO4egRqc=";
   };
 
   vendorSha256 = "sha256-2mncc21ecpv17Xp8PA9GIodoaCxNBacbbya/shU8T9Y=";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ec10fb1b9abb..d4fb7dcbdcac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1011,7 +1011,9 @@ with pkgs;
 
   addic7ed-cli = callPackage ../tools/misc/addic7ed-cli { };
 
-  addlicense = callPackage ../tools/misc/addlicense { };
+  addlicense = callPackage ../tools/misc/addlicense {
+    buildGoModule = buildGo118Module;
+  };
 
   adenum  = callPackage ../tools/security/adenum { };
 
