From: "sinavir" <sinavir@sinavir.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gvisor: build and install the sidecar binaries
Date: Sat, 12 Dec 2026 22:49:49 +0000
Message-ID: <601572.patch.3d0aa6161bd9@nixpkgs.nixlore.dev>
In-Reply-To: <601572@nixpkgs.nixlore.dev>
References: <601572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601572/commits/3d0aa6161bd90492ae2314f87ed39f1f6b82e233
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also adds grist to the tests

Co-authored-by: Raito Bezarius <masterancpp@gmail.com>
(cherry picked from commit 5a6f0e487ab26862f7633c695e2e69abbd71c8d8)
---
 pkgs/by-name/gv/gvisor/package.nix | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gv/gvisor/package.nix b/pkgs/by-name/gv/gvisor/package.nix
index 088c36f91c6a..8a92b984e5d7 100644
--- a/pkgs/by-name/gv/gvisor/package.nix
+++ b/pkgs/by-name/gv/gvisor/package.nix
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
 
