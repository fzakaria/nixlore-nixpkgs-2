From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kube3d: 5.4.4 -> 5.4.8
Date: Mon, 06 Mar 2023 12:07:59 +0000
Message-ID: <219825.patch.928447d274f6@nixpkgs.nixlore.dev>
In-Reply-To: <219825@nixpkgs.nixlore.dev>
References: <219825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219825/commits/928447d274f60b9c6a28b094d189c8fa0be96caf
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have to jump through some hoops to get k3d to compile

Added back a k3sVersion since the fallback value is really old
---
 .../networking/cluster/kube3d/default.nix         | 15 ++++++++++-----
 pkgs/top-level/all-packages.nix                   |  2 +-
 2 files changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kube3d/default.nix b/pkgs/applications/networking/cluster/kube3d/default.nix
index 395010dd4c9a..2824af553a00 100644
--- a/pkgs/applications/networking/cluster/kube3d/default.nix
+++ b/pkgs/applications/networking/cluster/kube3d/default.nix
@@ -2,7 +2,7 @@
 , buildGoModule
 , fetchFromGitHub
 , installShellFiles
-, k3sVersion ? null
+, k3sVersion ? "1.25.6-k3s1"
 }:
 
 let
@@ -15,15 +15,20 @@ let
 in
 buildGoModule rec {
   pname = "kube3d";
-  version = "5.4.4";
+  version = "5.4.8";
 
   src = fetchFromGitHub {
     owner = "k3d-io";
     repo = "k3d";
     rev = "v${version}";
-    sha256 = "sha256-3J25Aj/otKDCWJ+YqAsoJogU2vckZMy7fsS8XR2EMgE=";
+    sha256 = "sha256-AweoDdw1ZktRofQZgBfzsvwuA8lVS8SDbctk5HrUAyg=";
   };
-  vendorSha256 = null;
+  # the committed vendor dir is out of sync
+  # https://github.com/k3d-io/k3d/issues/1237
+  deleteVendor = true;
+  vendorSha256 = "sha256-Dwh1VsxRiX5Mrz4FboNTfz+ql0BQIXekk+W5XNrmZsU=";
+  # needs go workspaces to successfully compile due to docker/cli dependency
+  proxyVendor = true;
 
   nativeBuildInputs = [ installShellFiles ];
 
@@ -33,7 +38,7 @@ buildGoModule rec {
     let t = "github.com/k3d-io/k3d/v5/version"; in
     [ "-s" "-w" "-X ${t}.Version=v${version}" ] ++ lib.optionals k3sVersionSet [ "-X ${t}.K3sVersion=v${k3sVersion}" ];
 
-   preCheck = ''
+  preCheck = ''
     # skip test that uses networking
     substituteInPlace version/version_test.go \
       --replace "TestGetK3sVersion" "SkipGetK3sVersion"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bac25804dd8b..138372e9355b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39266,7 +39266,7 @@ with pkgs;
   dapper = callPackage ../development/tools/dapper { };
 
   kube3d =  callPackage ../applications/networking/cluster/kube3d {
-    buildGoModule = buildGo118Module; # tests fail with 1.19
+    buildGoModule = buildGo120Module;
   };
 
   zfs-prune-snapshots = callPackage ../tools/backup/zfs-prune-snapshots {};
