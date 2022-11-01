From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubemqctl: 3.5.1 -> 3.6.1
Date: Tue, 01 Nov 2022 02:22:54 +0000
Message-ID: <198867.patch.c6c948ef6199@nixpkgs.nixlore.dev>
In-Reply-To: <198867@nixpkgs.nixlore.dev>
References: <198867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198867/commits/c6c948ef6199782e4a455b75ca49f8a835048893
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/kubemqctl/default.nix  | 25 +++++++++++++------
 pkgs/top-level/all-packages.nix               |  5 +---
 2 files changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kubemqctl/default.nix b/pkgs/applications/networking/cluster/kubemqctl/default.nix
index a5ad1ea0a773..72cf06f39f13 100644
--- a/pkgs/applications/networking/cluster/kubemqctl/default.nix
+++ b/pkgs/applications/networking/cluster/kubemqctl/default.nix
@@ -1,25 +1,34 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub, fetchpatch }:
 
 buildGoModule rec {
   pname = "kubemqctl";
-  version = "3.5.1";
+  version = "3.6.1";
+
   src = fetchFromGitHub {
     owner = "kubemq-io";
     repo = pname;
     rev = "v${version}";
-    sha256 = "0daqvd1y6b87xvnpdl2k0sa91zdmp48r0pgp6dvnb2l44ml8a4z0";
+    sha256 = "sha256-z6Xvxw2mPiwgRQJhwgDt3YmmVu8aLVwP8ih2aOtGS3o=";
   };
 
+  vendorSha256 = "sha256-vRI/KTgxvNiVmIWf3XgA0T7IW+IRb5UAYCGtAUEVt+w=";
+
+  patches = [
+    # Add missing go.sum
+    (fetchpatch {
+      url = "https://github.com/kubemq-io/kubemqctl/pull/22/commits/18db7fc8aa8dfdfdea4077cf471d8469740c63ca.patch";
+      sha256 = "sha256-nLme6uFqGdkp/w/s8EIo/vekDbZBzhgbdzNRn/wg5yA=";
+    })
+  ];
+
   ldflags = [ "-w" "-s" "-X main.version=${version}" ];
 
   doCheck = false; # TODO tests are failing
 
-  vendorSha256 = "1agn6i7cnsb5igvvbjzlaa5fgssr5h7h25y440q44bk16jxk6s74";
-
-  meta = {
+  meta = with lib; {
     homepage = "https://github.com/kubemq-io/kubemqctl";
     description = "Kubemqctl is a command line interface (CLI) for Kubemq Kubernetes Message Broker.";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ brianmcgee ];
+    license = licenses.asl20;
+    maintainers = with maintainers; [ brianmcgee ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d08b09c37e3d..84fa7a0dc6f6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29706,10 +29706,7 @@ with pkgs;
   kubectl = callPackage ../applications/networking/cluster/kubernetes/kubectl.nix { };
   kubectl-convert = kubectl.convert;
 
-  kubemqctl = callPackage ../applications/networking/cluster/kubemqctl {
-    # pinned due to build failure or vendoring problems. When unpinning double check with: nix-build -A $name.go-modules --rebuild
-    buildGoModule = buildGo117Module;
-  };
+  kubemqctl = callPackage ../applications/networking/cluster/kubemqctl { };
 
   kubent = callPackage ../applications/networking/cluster/kubent { };
 
