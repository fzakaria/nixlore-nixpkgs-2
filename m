From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kibana: Make nodejs overridable without prior version knowledge
Date: Mon, 05 Jun 2023 17:11:15 +0000
Message-ID: <236117.patch.cc9d94d97024@nixpkgs.nixlore.dev>
In-Reply-To: <236117@nixpkgs.nixlore.dev>
References: <236117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236117/commits/cc9d94d97024711639593fcc202624f6b5ee6f32
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/kibana/7.x.nix | 3 +--
 pkgs/top-level/all-packages.nix            | 4 +++-
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/kibana/7.x.nix b/pkgs/development/tools/misc/kibana/7.x.nix
index eaf5247a4165..aabee1033cba 100644
--- a/pkgs/development/tools/misc/kibana/7.x.nix
+++ b/pkgs/development/tools/misc/kibana/7.x.nix
@@ -4,13 +4,12 @@
 , stdenv
 , makeWrapper
 , fetchurl
-, nodejs_16
+, nodejs
 , coreutils
 , which
 }:
 
 let
-  nodejs = nodejs_16;
   inherit (builtins) elemAt;
   info = lib.splitString "-" stdenv.hostPlatform.system;
   arch = elemAt info 0;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 35d07c59568d..c1750b54f451 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9133,7 +9133,9 @@ with pkgs;
 
   kluctl = callPackage ../applications/networking/cluster/kluctl { };
 
-  kibana7 = callPackage ../development/tools/misc/kibana/7.x.nix { };
+  kibana7 = callPackage ../development/tools/misc/kibana/7.x.nix {
+    nodejs = nodejs_16;
+  };
   kibana = kibana7;
 
   kibi = callPackage ../applications/editors/kibi { };
