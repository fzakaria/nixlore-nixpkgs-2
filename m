From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] crosvm: use cpu arch name to find seccomp files
Date: Fri, 05 Aug 2022 12:30:37 +0000
Message-ID: <185249.patch.f562cbb2709d@nixpkgs.nixlore.dev>
In-Reply-To: <185249@nixpkgs.nixlore.dev>
References: <185249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185249/commits/f562cbb2709df4e075a88eb0b8c62bca13d445c4
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This matches for both supported platforms, and the package is already
marked incompatible with other processes, so we can simplify here.
---
 .../virtualization/crosvm/default.nix           | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/virtualization/crosvm/default.nix b/pkgs/applications/virtualization/crosvm/default.nix
index c09d1463b171..b387daf3b370 100644
--- a/pkgs/applications/virtualization/crosvm/default.nix
+++ b/pkgs/applications/virtualization/crosvm/default.nix
@@ -5,14 +5,7 @@
 }:
 
 let
-
   upstreamInfo = with builtins; fromJSON (readFile ./upstream-info.json);
-
-  arch = with stdenv.hostPlatform;
-    if isAarch64 then "aarch64"
-    else if isx86_64 then "x86_64"
-    else throw "no seccomp policy files available for host platform";
-
 in
 
 rustPlatform.buildRustPackage rec {
@@ -35,16 +28,18 @@ rustPlatform.buildRustPackage rec {
     libcap libdrm libepoxy minijail virglrenderer wayland wayland-protocols
   ];
 
+  arch = stdenv.hostPlatform.parsed.cpu.name;
+
   postPatch = ''
     cp ${./Cargo.lock} Cargo.lock
-    sed -i "s|/usr/share/policy/crosvm/|$PWD/seccomp/${arch}/|g" \
-        seccomp/${arch}/*.policy
+    sed -i "s|/usr/share/policy/crosvm/|$PWD/seccomp/$arch/|g" \
+        seccomp/$arch/*.policy
   '';
 
   preBuild = ''
     export DEFAULT_SECCOMP_POLICY_DIR=$out/share/policy
 
-    for policy in seccomp/${arch}/*.policy; do
+    for policy in seccomp/$arch/*.policy; do
         compile_seccomp_policy \
             --default-action trap $policy ''${policy%.policy}.bpf
     done
@@ -54,7 +49,7 @@ rustPlatform.buildRustPackage rec {
 
   postInstall = ''
     mkdir -p $out/share/policy/
-    cp -v seccomp/${arch}/*.bpf $out/share/policy/
+    cp -v seccomp/$arch/*.bpf $out/share/policy/
   '';
 
   CROSVM_CARGO_TEST_KERNEL_BINARY =
