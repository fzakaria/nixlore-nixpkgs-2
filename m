From: "Iury Fukuda" <zbioe@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] kumactl: review changes request
Date: Sat, 16 Oct 2021 09:15:07 +0000
Message-ID: <141858.patch.ff37a1bca3d0@nixpkgs.nixlore.dev>
In-Reply-To: <141858@nixpkgs.nixlore.dev>
References: <141858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141858/commits/ff37a1bca3d02fc8f449fbd76bff2b524030228e
X-GitHub-Login: zbioe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/kumactl/default.nix | 8 ++++----
 pkgs/top-level/all-packages.nix                          | 2 +-
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kumactl/default.nix b/pkgs/applications/networking/cluster/kumactl/default.nix
index 449ada7d139e..f62f926efa6b 100644
--- a/pkgs/applications/networking/cluster/kumactl/default.nix
+++ b/pkgs/applications/networking/cluster/kumactl/default.nix
@@ -1,10 +1,10 @@
 { lib, fetchFromGitHub, buildGoModule }:
+
 let
   version = "1.3.1";
-  pname = "kumactl";
-  home = "github.com/kumahq/kuma";
 in buildGoModule {
-  inherit pname version;
+  inherit version;
+  pname = "kumactl";
   src = fetchFromGitHub {
     owner = "kumahq";
     repo = "kuma";
@@ -17,7 +17,7 @@ in buildGoModule {
   subPackages = [ "app/kumactl" ];
 
   ldflags = let
-    prefix = "${home}/pkg/version";
+    prefix = "github.com/kumahq/kuma/pkg/version";
   in [
     "-s" "-w"
     "-X ${prefix}.version=${version}"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2955ce61028d..16452d3973ea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26062,7 +26062,7 @@ with pkgs;
   linkerd_edge = callPackage ../applications/networking/cluster/linkerd/edge.nix { };
   linkerd_stable = linkerd;
 
-  kumactl = callPackage ../applications/networking/cluster/kumactl/default.nix { };
+  kumactl = callPackage ../applications/networking/cluster/kumactl { };
 
   kile-wl = callPackage ../applications/misc/kile-wl { };
 
