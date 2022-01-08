From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] kubectl: move alongside kubernetes
Date: Sat, 08 Jan 2022 05:50:02 +0000
Message-ID: <153949.patch.82ef945e647a@nixpkgs.nixlore.dev>
In-Reply-To: <153949@nixpkgs.nixlore.dev>
References: <153949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153949/commits/82ef945e647a2a090dc6dabd46877e926f199fa9
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/kubectl/default.nix    | 29 -------------------
 .../networking/cluster/kubernetes/kubectl.nix | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 +-
 3 files changed, 30 insertions(+), 31 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/kubectl/default.nix
 create mode 100644 pkgs/applications/networking/cluster/kubernetes/kubectl.nix

diff --git a/pkgs/applications/networking/cluster/kubectl/default.nix b/pkgs/applications/networking/cluster/kubectl/default.nix
deleted file mode 100644
index fec93d8878e0..000000000000
--- a/pkgs/applications/networking/cluster/kubectl/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ stdenv, kubernetes, installShellFiles }:
-
-stdenv.mkDerivation {
-  pname = "kubectl";
-  version = kubernetes.version;
-
-  # kubectl is currently part of the main distribution but will eventially be
-  # split out (see homepage)
-  dontUnpack = true;
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  outputs = [ "out" "man" ];
-
-  installPhase = ''
-    install -D ${kubernetes}/bin/kubectl -t $out/bin
-
-    installManPage "${kubernetes.man}/share/man/man1"/kubectl*
-
-    installShellCompletion --cmd kubectl \
-      --bash <($out/bin/kubectl completion bash) \
-      --zsh <($out/bin/kubectl completion zsh)
-  '';
-
-  meta = kubernetes.meta // {
-    description = "Kubernetes CLI";
-    homepage = "https://github.com/kubernetes/kubectl";
-  };
-}
diff --git a/pkgs/applications/networking/cluster/kubernetes/kubectl.nix b/pkgs/applications/networking/cluster/kubernetes/kubectl.nix
new file mode 100644
index 000000000000..fec93d8878e0
--- /dev/null
+++ b/pkgs/applications/networking/cluster/kubernetes/kubectl.nix
@@ -0,0 +1,29 @@
+{ stdenv, kubernetes, installShellFiles }:
+
+stdenv.mkDerivation {
+  pname = "kubectl";
+  version = kubernetes.version;
+
+  # kubectl is currently part of the main distribution but will eventially be
+  # split out (see homepage)
+  dontUnpack = true;
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  outputs = [ "out" "man" ];
+
+  installPhase = ''
+    install -D ${kubernetes}/bin/kubectl -t $out/bin
+
+    installManPage "${kubernetes.man}/share/man/man1"/kubectl*
+
+    installShellCompletion --cmd kubectl \
+      --bash <($out/bin/kubectl completion bash) \
+      --zsh <($out/bin/kubectl completion zsh)
+  '';
+
+  meta = kubernetes.meta // {
+    description = "Kubernetes CLI";
+    homepage = "https://github.com/kubernetes/kubectl";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fcdea08f9fe0..132448eaf151 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26603,6 +26603,7 @@ with pkgs;
   kubeval-schema = callPackage ../applications/networking/cluster/kubeval/schema.nix { };
 
   kubernetes = callPackage ../applications/networking/cluster/kubernetes { };
+  kubectl = callPackage ../applications/networking/cluster/kubernetes/kubectl.nix { };
 
   kubeseal = callPackage ../applications/networking/cluster/kubeseal { };
 
@@ -26612,8 +26613,6 @@ with pkgs;
 
   kubecolor = callPackage ../applications/networking/cluster/kubecolor { };
 
-  kubectl = callPackage ../applications/networking/cluster/kubectl { };
-
   kubebuilder = callPackage ../applications/networking/cluster/kubebuilder { };
 
   kuttl = callPackage ../applications/networking/cluster/kuttl {
