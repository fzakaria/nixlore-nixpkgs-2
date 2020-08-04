From: "Michael Faille" <michael@faille.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k8s-gen: init 20200804-27edf66731c4c32a2b13ed7376f75e5291665a52
Date: Tue, 04 Aug 2020 12:34:35 +0000
Message-ID: <94657.patch.10b91e40958c@nixpkgs.nixlore.dev>
In-Reply-To: <94657@nixpkgs.nixlore.dev>
References: <94657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94657/commits/10b91e40958cc7a27cfb2114768c76c4a7dea7d1
X-GitHub-Login: mikefaille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/k8s-gen/default.nix    | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/applications/networking/cluster/k8s-gen/default.nix

diff --git a/pkgs/applications/networking/cluster/k8s-gen/default.nix b/pkgs/applications/networking/cluster/k8s-gen/default.nix
new file mode 100644
index 000000000000..055287c825a0
--- /dev/null
+++ b/pkgs/applications/networking/cluster/k8s-gen/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, buildGoModule, fetchgit, lib }:
+
+buildGoModule rec {
+  pname = "k8s-gen";
+  version = "20200804-${stdenv.lib.strings.substring 0 7 rev}";
+  rev = "27edf66731c4c32a2b13ed7376f75e5291665a52";
+
+  src = fetchGit {
+    url = "https://github.com/jsonnet-libs/k8s";
+    inherit rev;
+
+  };
+
+  vendorSha256 = "1dl21vip5mwz2xrxhvwv4vq6v37bm89mi8qyhy7hqfl7ccgz7zak";
+
+  postInstall = ''
+    mv $out/bin/{k8s,k8s-gen}
+  '';
+
+  meta = with lib; {
+    description = "A code generator for the Jsonnet Kubernetes library";
+    homepage = "https://github.com/jsonnet-libs/k8s";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ mikefaille ];
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6cd026e45b86..7f9be61f84cb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20848,6 +20848,8 @@ in
 
   k3s = callPackage ../applications/networking/cluster/k3s {};
 
+  k8s-gen = callPackage ../applications/networking/cluster/k8s-gen { };
+
   k9copy = libsForQt5.callPackage ../applications/video/k9copy {};
 
   kail = callPackage ../tools/networking/kail {  };
