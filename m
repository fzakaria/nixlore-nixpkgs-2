From: "Martin Schwaighofer" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu: should only enable and warn about KVM on Linux
Date: Thu, 02 Dec 2021 17:41:42 +0000
Message-ID: <148305.patch.0369a7388fa2@nixpkgs.nixlore.dev>
In-Reply-To: <148305@nixpkgs.nixlore.dev>
References: <148305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148305/commits/0369a7388fa2c478d2287907e712cbee6c888e2f
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #125948 introduced a warning when KVM is not available,
which should only be emitted on Linux.
Similarly the -enable-kvm flag itself also never
needs to be added on platforms other than Linux.
---
 pkgs/applications/virtualization/qemu/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index 2955b2272980..c751651d4b2b 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -242,13 +242,17 @@ stdenv.mkDerivation rec {
   preBuild = "cd build";
 
   # Add a ‘qemu-kvm’ wrapper for compatibility/convenience.
-  postInstall = ''
-    install -m755 -D $emitKvmWarningsPath $out/libexec/emit-kvm-warnings
+  postInstall =
+    lib.optionalString stdenv.isLinux ''
+      install -m755 -D $emitKvmWarningsPath $out/libexec/emit-kvm-warnings
+    '' + ''
     if [ -x $out/bin/qemu-system-${stdenv.hostPlatform.qemuArch} ]; then
       makeWrapper $out/bin/qemu-system-${stdenv.hostPlatform.qemuArch} \
-                  $out/bin/qemu-kvm \
+                  $out/bin/qemu-kvm ${
+      lib.optionalString stdenv.isLinux '' \
                   --run $out/libexec/emit-kvm-warnings \
                   --add-flags "\$([ -r /dev/kvm -a -w /dev/kvm ] && echo -enable-kvm)"
+      ''}
     fi
   '';
 
