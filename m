From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cni-plugin-flannel: move to flannel directory
Date: Sun, 12 Sep 2021 01:08:47 +0000
Message-ID: <137457.patch.f3ce1965b11e@nixpkgs.nixlore.dev>
In-Reply-To: <137457@nixpkgs.nixlore.dev>
References: <137457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137457/commits/f3ce1965b11e94382f0359a4871cf2fe83820ad9
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/cni/plugin-flannel.nix | 29 -------------------
 pkgs/tools/networking/flannel/plugin.nix      | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 30 insertions(+), 30 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/cni/plugin-flannel.nix
 create mode 100644 pkgs/tools/networking/flannel/plugin.nix

diff --git a/pkgs/applications/networking/cluster/cni/plugin-flannel.nix b/pkgs/applications/networking/cluster/cni/plugin-flannel.nix
deleted file mode 100644
index 69a4718d6039..000000000000
--- a/pkgs/applications/networking/cluster/cni/plugin-flannel.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib, pkgs, buildGoModule, fetchFromGitHub }:
-
-buildGoModule {
-  pname = "cni-plugin-flannel";
-  version = "unstable-2021-09-10";
-
-  src = fetchFromGitHub {
-    owner = "flannel-io";
-    repo = "cni-plugin";
-    rev = "8ce83510da59681da905dccb8364af9472cac341";
-    sha256 = "sha256-x6F8n+IJ1pZdbDwniWWmoGKgQm235ax3mbOcbYqWLCs=";
-  };
-
-  vendorSha256 = "sha256-TLAwE3pTnJYOi1AsOQfsG6t3xLKOah/7DvYjsqyltKs=";
-
-  postInstall = ''
-    mv $out/bin/cni-plugin $out/bin/flannel
-  '';
-
-  doCheck = false;
-
-  meta = with lib; {
-    description = "flannel CNI plugin";
-    homepage = "https://github.com/flannel-io/cni-plugin/";
-    license = licenses.asl20;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ abbe ];
-  };
-}
diff --git a/pkgs/tools/networking/flannel/plugin.nix b/pkgs/tools/networking/flannel/plugin.nix
new file mode 100644
index 000000000000..657be79b61bf
--- /dev/null
+++ b/pkgs/tools/networking/flannel/plugin.nix
@@ -0,0 +1,29 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule {
+  pname = "cni-plugin-flannel";
+  version = "unstable-2021-09-10";
+
+  src = fetchFromGitHub {
+    owner = "flannel-io";
+    repo = "cni-plugin";
+    rev = "8ce83510da59681da905dccb8364af9472cac341";
+    sha256 = "sha256-x6F8n+IJ1pZdbDwniWWmoGKgQm235ax3mbOcbYqWLCs=";
+  };
+
+  vendorSha256 = "sha256-TLAwE3pTnJYOi1AsOQfsG6t3xLKOah/7DvYjsqyltKs=";
+
+  postInstall = ''
+    mv $out/bin/cni-plugin $out/bin/flannel
+  '';
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "flannel CNI plugin";
+    homepage = "https://github.com/flannel-io/cni-plugin/";
+    license = licenses.asl20;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ abbe ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5a0be5f8ff3f..08bd1f838c0e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4881,6 +4881,7 @@ with pkgs;
   fgallery = callPackage ../tools/graphics/fgallery { };
 
   flannel = callPackage ../tools/networking/flannel { };
+  cni-plugin-flannel = callPackage ../tools/networking/flannel/plugin.nix {};
 
   flare = callPackage ../games/flare {
     inherit (darwin.apple_sdk.frameworks) Cocoa;
@@ -23954,7 +23955,6 @@ with pkgs;
 
   cni = callPackage ../applications/networking/cluster/cni {};
   cni-plugins = callPackage ../applications/networking/cluster/cni/plugins.nix {};
-  cni-plugin-flannel = callPackage ../applications/networking/cluster/cni/plugin-flannel.nix {};
 
   dnsname-cni = callPackage ../applications/networking/cluster/dnsname-cni {};
 
