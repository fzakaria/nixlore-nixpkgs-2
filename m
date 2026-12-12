From: "sinavir" <sinavir@sinavir.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gvisor: 20261116.0 -> 20261123.2
Date: Sat, 12 Dec 2026 20:07:04 +0000
Message-ID: <601515.patch.cac3f3ceccf6@nixpkgs.nixlore.dev>
In-Reply-To: <601515@nixpkgs.nixlore.dev>
References: <601515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601515/commits/cac3f3ceccf645681d1aa41d1ed3709729aabf64
X-GitHub-Login: sinavir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Raito Bezarius <masterancpp@gmail.com>
---
 pkgs/by-name/gv/gvisor/package.nix | 29 ++++++++++++++++++++++++-----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gv/gvisor/package.nix b/pkgs/by-name/gv/gvisor/package.nix
index a393729a829c..8a92b984e5d7 100644
--- a/pkgs/by-name/gv/gvisor/package.nix
+++ b/pkgs/by-name/gv/gvisor/package.nix
@@ -12,7 +12,7 @@
 
 buildGoModule {
   pname = "gvisor";
-  version = "20261116.0";
+  version = "20261207.4";
 
   # gvisor provides a synthetic go branch (https://github.com/google/gvisor/tree/go)
   # that can be used to build gvisor without bazel.
@@ -21,8 +21,8 @@ buildGoModule {
   src = fetchFromGitHub {
     owner = "google";
     repo = "gvisor";
-    rev = "3eadbee7083407d44e0a12b94a9fdf4e59293f93";
-    hash = "sha256-Box8bmhxjiRCIWh5/OBCljNd0/j+nVU48D+kFQAn4VU=";
+    rev = "dc9e2b7582b3cbebd6a7752c0adafb2d9cf0628d";
+    hash = "sha256-xOvAGagncBAEXZxTuHin8Dh8pknT8Q54DHKy6E45daY=";
   };
 
   # Replace the placeholder with the actual path to ldconfig
@@ -31,7 +31,7 @@ buildGoModule {
       --replace-fail '"/sbin/ldconfig"' '"${glibc}/bin/ldconfig"'
   '';
 
-  vendorHash = "sha256-TOKSscirbx+/17LYfDdNfoDS8E6aTLMbNAD0lMlqkn8=";
+  vendorHash = "sha256-MmcRWoZqJiXMOlDpFAW1uQgiXtHAxJCjdlkJ9lPp9qg=";
 
   nativeBuildInputs = [ makeWrapper ];
 
@@ -44,6 +44,10 @@ buildGoModule {
 
   subPackages = [
     "runsc"
+    "runsc/cmd/sentry"
+    "runsc/checkpointgofer"
+    "runsc/cmd/netgofer"
+    "runsc/cmd/metricserver"
     "shim"
   ];
 
@@ -58,6 +62,21 @@ buildGoModule {
         ]
       }
     mv $out/bin/shim $out/bin/containerd-shim-runsc-v1
+
+    mkdir -p $out/bin/gvisor-bin
+
+    mv $out/bin/sentry $out/bin/gvisor-bin/gvisor_sentry
+    mv $out/bin/checkpointgofer $out/bin/gvisor-bin/checkpointgofer
+    mv $out/bin/netgofer $out/bin/gvisor-bin/runsc-netgofer
+    mv $out/bin/metricserver $out/bin/gvisor-bin/runsc-metric-server
+
+    freestanding="-Os -ffreestanding -fno-sanitize=all -fno-stack-protector \
+      -fno-asynchronous-unwind-tables -fno-unwind-tables -static -nostdlib \
+      -nostartfiles -Wl,--build-id=none -Wl,--gc-sections -Wl,-n -Wl,-s \
+      -fno-pie -no-pie"
+    $CC $freestanding -o $out/bin/gvisor-bin/gvisor-sentry-prewarmer runsc/prewarmer/prewarmer.c
+    $CC $freestanding -o $out/bin/gvisor-bin/runsc-fd-parking runsc/fdparking/fdparking.c
+    $CC $freestanding -o $out/bin/gvisor-bin/gvisor-proc-umounter runsc/procumounter/procumounter.c
   '';
 
   # The go.mod that gVisor publishes is not `go mod tidy`-clean: it still
@@ -87,7 +106,7 @@ buildGoModule {
   '';
 
   passthru = {
-    tests = { inherit (nixosTests) gvisor; };
+    tests = { inherit (nixosTests) gvisor grist; };
     updateScript = ./update.sh;
   };
 
