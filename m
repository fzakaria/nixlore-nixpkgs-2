From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove kubecfg
Date: Tue, 05 Apr 2022 12:07:56 +0000
Message-ID: <167337.patch.6d067934ed9b@nixpkgs.nixlore.dev>
In-Reply-To: <167337@nixpkgs.nixlore.dev>
References: <167337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167337/commits/6d067934ed9b59dcdd4870f69efdb7e840eb0635
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/kubecfg/default.nix    | 33 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 2 files changed, 35 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/kubecfg/default.nix

diff --git a/pkgs/applications/networking/cluster/kubecfg/default.nix b/pkgs/applications/networking/cluster/kubecfg/default.nix
deleted file mode 100644
index 0169442e1bfe..000000000000
--- a/pkgs/applications/networking/cluster/kubecfg/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib, buildGoPackage, fetchFromGitHub, installShellFiles }:
-
-buildGoPackage rec {
-  pname = "kubecfg";
-  version = "0.22.0";
-
-  src = fetchFromGitHub {
-    owner = "bitnami";
-    repo = "kubecfg";
-    rev = "v${version}";
-    sha256 = "sha256-8U/A4F4DboS46ftpuk5fQGT2Y0V+X0y0L3/o4x8qpnY=";
-  };
-
-  goPackagePath = "github.com/bitnami/kubecfg";
-
-  ldflags = [ "-s" "-w" "-X main.version=v${version}" ];
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  postInstall = ''
-    installShellCompletion --cmd kubecfg \
-      --bash <($out/bin/kubecfg completion --shell=bash) \
-      --zsh  <($out/bin/kubecfg completion --shell=zsh)
-  '';
-
-  meta = {
-    description = "A tool for managing Kubernetes resources as code";
-    homepage = "https://github.com/bitnami/kubecfg";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ benley ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fc149536fbbc..074a4061a424 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27118,8 +27118,6 @@ with pkgs;
 
   kubedb-cli = callPackage ../applications/networking/cluster/kubedb-cli { };
 
-  kubecfg = callPackage ../applications/networking/cluster/kubecfg { };
-
   kube-score = callPackage ../applications/networking/cluster/kube-score { };
 
   kubectl-evict-pod = callPackage ../applications/networking/cluster/kubectl-evict-pod { };
