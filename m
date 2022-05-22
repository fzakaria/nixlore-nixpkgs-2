From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gvisor: 20210518.0 -> 20220516.0
Date: Sun, 22 May 2022 15:05:28 +0000
Message-ID: <174003.patch.e135f5773ac2@nixpkgs.nixlore.dev>
In-Reply-To: <174003@nixpkgs.nixlore.dev>
References: <174003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174003/commits/e135f5773ac2b6cd924142194fa7e9084f277a3c
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/gvisor/build-rule.patch    | 36 +++++++++++++++++++
 .../virtualization/gvisor/default.nix         | 26 ++++++++------
 pkgs/top-level/all-packages.nix               |  4 +--
 3 files changed, 53 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/applications/virtualization/gvisor/build-rule.patch

diff --git a/pkgs/applications/virtualization/gvisor/build-rule.patch b/pkgs/applications/virtualization/gvisor/build-rule.patch
new file mode 100644
index 000000000000..95fd81e424ab
--- /dev/null
+++ b/pkgs/applications/virtualization/gvisor/build-rule.patch
@@ -0,0 +1,36 @@
+diff --git a/WORKSPACE b/WORKSPACE
+index 9fd92eda8..a212e4b12 100644
+--- a/WORKSPACE
++++ b/WORKSPACE
+@@ -58,20 +58,21 @@ http_archive(
+     ],
+ )
+ 
+-load("@io_bazel_rules_go//go:deps.bzl", "go_download_sdk", "go_rules_dependencies")
++load("@io_bazel_rules_go//go:deps.bzl", "go_register_toolchains", "go_rules_dependencies")
+ load("@bazel_gazelle//:deps.bzl", "gazelle_dependencies", "go_repository")
+ 
+ go_rules_dependencies()
+ 
+-go_download_sdk(
+-    name = "go_sdk",
+-    # This implements a fix in the types package which dramatically speeds up
+-    # analysis. Without this fix, the nogo rules will often fail to run in
+-    # time on our continuous integration.
+-    patch = "//tools:go_types_memoize.patch",
+-    patch_strip = 2,
+-    version = "1.17.6",
+-)
++#go_download_sdk(
++#    name = "go_sdk",
++#    # This implements a fix in the types package which dramatically speeds up
++#    # analysis. Without this fix, the nogo rules will often fail to run in
++#    # time on our continuous integration.
++#    patch = "//tools:go_types_memoize.patch",
++#    patch_strip = 2,
++#    version = "1.17.6",
++#)
++go_register_toolchains(go_version = "host")
+ 
+ gazelle_dependencies()
+ 
diff --git a/pkgs/applications/virtualization/gvisor/default.nix b/pkgs/applications/virtualization/gvisor/default.nix
index cf6f2102e6ac..aa70d41be3d5 100644
--- a/pkgs/applications/virtualization/gvisor/default.nix
+++ b/pkgs/applications/virtualization/gvisor/default.nix
@@ -1,6 +1,8 @@
 { lib
 , buildBazelPackage
+, bazel_5
 , fetchFromGitHub
+, fetchzip
 , callPackage
 , bash
 , cacert
@@ -22,11 +24,6 @@ let
     substituteInPlace tools/defs.bzl \
       --replace "#!/bin/bash" "#!${bash}/bin/bash"
 
-    # Tell rules_go to use the Go binary found in the PATH
-    sed -E -i \
-      -e 's|go_version\s*=\s*"[^"]+"|go_version = "host"|g' \
-      WORKSPACE
-
     # The gazelle Go tooling needs CA certs
     export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
 
@@ -42,7 +39,7 @@ let
     owner = "bazelbuild";
     repo = "rules_proto";
     rev = "f7a30f6f80006b591fa7c437fe5a951eb10bcbcf";
-    sha256 = "10bcw0ir0skk7h33lmqm38n9w4nfs24mwajnngkbs6jb5wsvkqv8";
+    sha256 = "sha256-aOO5NS9LGr3ms1YqXonQzhKeLBoVVzoGPHNqkCPgbIE=";
     extraPostFetch = ''
       sed -i 's|name = "protoc"|name = "_protoc_original"|' $out/proto/private/BUILD.release
       cat <<EOF >>$out/proto/private/BUILD.release
@@ -51,17 +48,26 @@ let
     '';
   };
 
-in buildBazelPackage rec {
+  buildBazelPackage' = buildBazelPackage.override { bazel = bazel_5; };
+
+in buildBazelPackage' rec {
   pname = "gvisor";
-  version = "20210518.0";
+  version = "20220516.0";
 
   src = fetchFromGitHub {
     owner = "google";
     repo  = "gvisor";
     rev   = "release-${version}";
-    sha256 = "15a6mlclnyfc9mx3bjksnnf4vla0xh0rv9kxdp34la4gw3c4hksn";
+    sha256 = "sha256-ZG78fcoCpxQ9HbF+sNvywLq3nMZPLYTcBWdSCEDmHwM=";
   };
 
+  # Currently still fails at
+  # ERROR: /build/source/pkg/metric/BUILD:23:14: GoCompilePkg pkg/metric/metric_go_proto.a failed: (Exit 1): builder failed: error executing command bazel-out/k8-opt-exec-2B5CBBC6-ST-3ea255117c10/bin/external/go_sdk/builder compilepkg -sdk external/go_sdk -installsuffix linux_amd64 -src ... (remaining 51 arguments skipped)
+
+  patches = [
+    ./build-rule.patch
+  ];
+
   nativeBuildInputs = [ git glibcLocales go makeWrapper python3 ];
 
   bazelTarget = "//runsc:runsc";
@@ -99,7 +105,7 @@ in buildBazelPackage rec {
       rm -f "$bazelOut"/java.log "$bazelOut"/java.log.*
     '';
 
-    sha256 = "13pahppm431m198v5bffrzq5iw8m79riplbfqp0afh384ln669hb";
+    sha256 = "sha256-44tbIb2stPgtXkMgRGyM4t0LZcAoi45xR+7MRWa0NKI=";
   };
 
   buildAttrs = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6707508cc04f..acf24489d54c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26920,9 +26920,7 @@ with pkgs;
 
   gv = callPackage ../applications/misc/gv { };
 
-  gvisor = callPackage ../applications/virtualization/gvisor {
-    go = go_1_16;
-  };
+  gvisor = callPackage ../applications/virtualization/gvisor {};
 
   gvisor-containerd-shim = callPackage ../applications/virtualization/gvisor/containerd-shim.nix { };
 
