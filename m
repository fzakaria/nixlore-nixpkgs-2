From: "Edli Merkaj" <edli.merkaj@identinet.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kubernetes-split-yaml: init at 0.3.0
Date: Fri, 06 Aug 2021 12:34:25 +0000
Message-ID: <132893.patch.59a4378960ca@nixpkgs.nixlore.dev>
In-Reply-To: <132893@nixpkgs.nixlore.dev>
References: <132893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132893/commits/59a4378960ca6cde6395dc526d9956704289e729
X-GitHub-Login: edlimerkaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/kubernetes-split-yaml/default.nix   | 24 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/tools/kubernetes-split-yaml/default.nix

diff --git a/pkgs/development/tools/kubernetes-split-yaml/default.nix b/pkgs/development/tools/kubernetes-split-yaml/default.nix
new file mode 100644
index 000000000000..f301db4f9b66
--- /dev/null
+++ b/pkgs/development/tools/kubernetes-split-yaml/default.nix
@@ -0,0 +1,24 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "kubernetes-split-yaml";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "mogensen";
+    repo = "kubernetes-split-yaml";
+    rev = "v${version}";
+    sha256 = "0b6ivmznbslcqp780v91qc7mrgydzkhf8jbjlwdn1k8rffkwynnd";
+  };
+
+  subPackages = ["."];
+
+  vendorSha256 = "0gxvzz5mx84jpanpp9cv7hv1h2j6w4zy42h4wb1zxlidafx3x95x";
+
+  meta = with lib; {
+    description = "Split the 'giant yaml file' into one file pr kubernetes resource";
+    license = licenses.mit;
+    maintainers = with maintainers; [ edlimerkaj ];
+    homepage = "https://github.com/mogensen/kubernetes-split-yaml";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ed1329180b20..693cef6cc3e2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25288,6 +25288,8 @@ in
 
   kubernetes-helm = callPackage ../applications/networking/cluster/helm { };
 
+  kubernetes-split-yaml = callPackage ../development/tools/kubernetes-split-yaml { };
+
   wrapHelm = callPackage ../applications/networking/cluster/helm/wrapper.nix { };
 
   kubernetes-helm-wrapped = wrapHelm kubernetes-helm {};
