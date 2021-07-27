From: "Edli Merkaj" <edli.merkaj@identinet.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add version 3.2.169 of jx
Date: Tue, 27 Jul 2021 10:12:57 +0000
Message-ID: <131664.patch.be52aded70c7@nixpkgs.nixlore.dev>
In-Reply-To: <131664@nixpkgs.nixlore.dev>
References: <131664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131664/commits/be52aded70c757e2376cd13e34e8789964aa612c
X-GitHub-Login: edlimerkaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/jx/default.nix         | 49 -------------------
 .../applications/networking/cluster/jx/jx.nix | 42 ++++++++++++++++
 .../applications/networking/cluster/jx/v2.nix | 26 ++++++++++
 .../applications/networking/cluster/jx/v3.nix | 20 ++++++++
 pkgs/top-level/all-packages.nix               |  4 +-
 5 files changed, 91 insertions(+), 50 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/jx/default.nix
 create mode 100644 pkgs/applications/networking/cluster/jx/jx.nix
 create mode 100644 pkgs/applications/networking/cluster/jx/v2.nix
 create mode 100644 pkgs/applications/networking/cluster/jx/v3.nix

diff --git a/pkgs/applications/networking/cluster/jx/default.nix b/pkgs/applications/networking/cluster/jx/default.nix
deleted file mode 100644
index d7fc1cb22429..000000000000
--- a/pkgs/applications/networking/cluster/jx/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{ buildGoModule, fetchFromGitHub, lib, installShellFiles }:
-
-buildGoModule rec {
-  pname = "jx";
-  version = "2.1.155";
-
-  src = fetchFromGitHub {
-    owner = "jenkins-x";
-    repo = "jx";
-    rev = "v${version}";
-    sha256 = "sha256-kwcmZSOA26XuSgNSHitGaMohalnLobabXf4z3ybSJtk=";
-  };
-
-  vendorSha256 = "sha256-ZtcCBXcJXX9ThzY6T0MhNfDDzRC9PYzRB1VyS4LLXLs=";
-
-  doCheck = false;
-
-  subPackages = [ "cmd/jx" ];
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  buildFlagsArray = ''
-    -ldflags=
-    -s -w
-    -X github.com/jenkins-x/jx/pkg/version.Version=${version}
-    -X github.com/jenkins-x/jx/pkg/version.Revision=${src.rev}
-    -X github.com/jenkins-x/jx/pkg/version.GitTreeState=clean
-  '';
-
-  postInstall = ''
-    for shell in bash zsh; do
-      $out/bin/jx completion $shell > jx.$shell
-      installShellCompletion jx.$shell
-    done
-  '';
-
-  meta = with lib; {
-    description = "Command line tool for installing and using Jenkins X";
-    homepage = "https://jenkins-x.io";
-    longDescription = ''
-      Jenkins X provides automated CI+CD for Kubernetes with Preview
-      Environments on Pull Requests using Jenkins, Knative Build, Prow,
-      Skaffold and Helm.
-    '';
-    license = licenses.asl20 ;
-    maintainers = with maintainers; [ kalbasit ];
-    platforms = platforms.linux ++ platforms.darwin;
-  };
-}
diff --git a/pkgs/applications/networking/cluster/jx/jx.nix b/pkgs/applications/networking/cluster/jx/jx.nix
new file mode 100644
index 000000000000..4962fb77d8c9
--- /dev/null
+++ b/pkgs/applications/networking/cluster/jx/jx.nix
@@ -0,0 +1,42 @@
+{ buildGoModule, fetchFromGitHub, lib }:
+with lib;
+{ pname, version, sha256, vendorSha256, subPackages ? [], buildFlagsArray ? [], postInstall ? [], nativeBuildInputs ? [] } @args:
+
+    buildGoModule rec {
+      inherit pname;
+      inherit version;
+
+      src = fetchFromGitHub {
+        owner = "jenkins-x";
+        repo = "jx";
+        rev = "v${version}";
+        inherit sha256;
+      };
+
+      inherit vendorSha256;
+
+      runVend = true;
+
+      doCheck = false;
+
+      inherit subPackages;
+
+      inherit nativeBuildInputs;
+
+      inherit buildFlagsArray;
+
+      inherit postInstall;
+
+      meta = with lib; {
+        description = "Command line tool for installing and using Jenkins X";
+        homepage = "https://jenkins-x.io";
+        longDescription = ''
+          Jenkins X provides automated CI+CD for Kubernetes with Preview
+          Environments on Pull Requests using Jenkins, Knative Build, Prow,
+          Skaffold and Helm.
+        '';
+        license = licenses.asl20 ;
+        maintainers = with maintainers; [ kalbasit ];
+        platforms = platforms.linux ++ platforms.darwin;
+      };
+    }
diff --git a/pkgs/applications/networking/cluster/jx/v2.nix b/pkgs/applications/networking/cluster/jx/v2.nix
new file mode 100644
index 000000000000..9cf3ab06e745
--- /dev/null
+++ b/pkgs/applications/networking/cluster/jx/v2.nix
@@ -0,0 +1,26 @@
+{ callPackage, installShellFiles }:
+
+let
+  buildJX = callPackage ./jx.nix {};
+  version = "2.1.155";
+  rev = "v"+version;
+in
+  buildJX {
+    pname = "jx-2";
+    inherit version;
+    sha256 = "sha256-kwcmZSOA26XuSgNSHitGaMohalnLobabXf4z3ybSJtk=";
+    vendorSha256 = "1f2gdjg3ss54i0dk4ws8p0r0c48i4lcs038m4yb4qx4113sckh4g";
+    subPackages = [ "cmd/jx" ];
+    buildFlagsArray = [
+      "-ldflags= -X github.com/jenkins-x/jx/pkg/cmd/version.Version=${version}
+      -X github.com/jenkins-x/jx/pkg/cmd/version.Revision=${rev}
+      -X github.com/jenkins-x/jx/pkg/cmd/version.GitTreeState=clean"
+      ];
+    nativeBuildInputs = [ installShellFiles ];
+    postInstall = [
+      "for shell in bash zsh; do
+        $out/bin/jx completion $shell > jx.$shell
+        installShellCompletion jx.$shell
+      done"
+    ];
+  }
diff --git a/pkgs/applications/networking/cluster/jx/v3.nix b/pkgs/applications/networking/cluster/jx/v3.nix
new file mode 100644
index 000000000000..9cfdf9471fa4
--- /dev/null
+++ b/pkgs/applications/networking/cluster/jx/v3.nix
@@ -0,0 +1,20 @@
+{ callPackage }:
+
+let
+  buildJX = callPackage ./jx.nix {};
+  version = "3.2.169";
+  rev = "v"+version;
+in
+  buildJX {
+    pname = "jx-3";
+    inherit version;
+    sha256 = "09fa5z7id3b44pp7yc8qiyr45cpzzgqqsa1zdv8bxhmg38ygbv17";
+    vendorSha256 = "06gm4kqldnm9w484d5c5563m3fdr9arry8jxprhy0x1jjsssbdc9";
+    subPackages = [ "cmd" ];
+    buildFlagsArray = [
+      "-ldflags= -X github.com/jenkins-x/jx/pkg/cmd/version.Version=${version}
+      -X github.com/jenkins-x/jx/pkg/cmd/version.Revision=${rev}
+      -X github.com/jenkins-x/jx/pkg/cmd/version.GitTreeState=clean"
+      ];
+    postInstall = [ "mv $out/bin/cmd $out/bin/jx" ];
+  }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1615b6344033..ae9e7f87681b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31584,7 +31584,9 @@ in
 
   go-swagger = callPackage ../development/tools/go-swagger { };
 
-  jx = callPackage ../applications/networking/cluster/jx {};
+  jx_2 = callPackage ../applications/networking/cluster/jx/v2.nix {};
+  jx_3 = callPackage ../applications/networking/cluster/jx/v3.nix {};
+  jx = jx_3;
 
   prow = callPackage ../applications/networking/cluster/prow { };
 
