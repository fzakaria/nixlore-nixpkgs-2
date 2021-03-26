From: "Henry Mortimer" <henry@morti.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubectl: only build kubectl and kubeadm
Date: Fri, 26 Mar 2021 09:57:59 +0000
Message-ID: <117675.patch.5dc036c2fd76@nixpkgs.nixlore.dev>
In-Reply-To: <117675@nixpkgs.nixlore.dev>
References: <117675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117675/commits/5dc036c2fd76219bf37468fcbe1e0f6a3ecd9b65
X-GitHub-Login: hennersz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

overrides the kubernetes package so only the default components
(kubectl and kubeadm) are built to reduce the build time.

also use pname and version instead of name
---
 pkgs/applications/networking/cluster/kubectl/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix                          | 4 +---
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kubectl/default.nix b/pkgs/applications/networking/cluster/kubectl/default.nix
index c550a0e2f2b6..a56995258b97 100644
--- a/pkgs/applications/networking/cluster/kubectl/default.nix
+++ b/pkgs/applications/networking/cluster/kubectl/default.nix
@@ -1,7 +1,7 @@
 { stdenv, kubernetes, installShellFiles }:
-
 stdenv.mkDerivation {
-  name = "kubectl-${kubernetes.version}";
+  pname = "kubectl";
+  version = kubernetes.version;
 
   # kubectl is currently part of the main distribution but will eventially be
   # split out (see homepage)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c23ffb81235e..d83d05a8a785 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23690,9 +23690,7 @@ in
 
   kubernix = callPackage ../applications/networking/cluster/kubernix { };
 
-  kubeconform = callPackage ../applications/networking/cluster/kubeconform { };
-
-  kubectl = callPackage ../applications/networking/cluster/kubectl { };
+  kubectl = callPackage ../applications/networking/cluster/kubectl { kubernetes = kubernetes.override { components = []; }; };
 
   kubectl-doctor = callPackage ../applications/networking/cluster/kubectl-doctor { };
 
