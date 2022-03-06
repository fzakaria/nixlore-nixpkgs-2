From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podman: includes missing edk2-aarch64-code.fd on aarch64-darwin
Date: Sun, 06 Mar 2022 14:24:56 +0000
Message-ID: <163015.patch.24d04d8ad228@nixpkgs.nixlore.dev>
In-Reply-To: <163015@nixpkgs.nixlore.dev>
References: <163015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163015/commits/24d04d8ad228dbd57633de95f85138e2e844f0a2
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/podman/default.nix | 12 ++++++++++++
 .../podman/fix-edk2-aarch64-darwin.patch            | 13 +++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/applications/virtualization/podman/fix-edk2-aarch64-darwin.patch

diff --git a/pkgs/applications/virtualization/podman/default.nix b/pkgs/applications/virtualization/podman/default.nix
index 7d783b211bbd..548fa686957e 100644
--- a/pkgs/applications/virtualization/podman/default.nix
+++ b/pkgs/applications/virtualization/podman/default.nix
@@ -13,6 +13,7 @@
 , systemd
 , go-md2man
 , nixosTests
+, qemu
 }:
 
 buildGoModule rec {
@@ -44,6 +45,14 @@ buildGoModule rec {
     systemd
   ];
 
+  patches = lib.optional (stdenv.isDarwin && stdenv.isAarch64) [
+    ./fix-edk2-aarch64-darwin.patch
+  ];
+
+  postPatch = lib.optional (stdenv.isDarwin && stdenv.isAarch64) ''
+    substituteAllInPlace pkg/machine/qemu/options_darwin_arm64.go;
+  '';
+
   buildPhase = ''
     runHook preBuild
     patchShebangs .
@@ -74,6 +83,9 @@ buildGoModule rec {
     PREFIX=$out make install.completions
     MANDIR=$man/share/man make install.man
     runHook postInstall
+  '' + lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) ''
+      mkdir $out/share/qemu
+      ln -s ${qemu}/share/qemu/edk2-aarch64-code.fd $out/share/qemu
   '';
 
   postFixup = lib.optionalString stdenv.isLinux ''
diff --git a/pkgs/applications/virtualization/podman/fix-edk2-aarch64-darwin.patch b/pkgs/applications/virtualization/podman/fix-edk2-aarch64-darwin.patch
new file mode 100644
index 000000000000..e6226943322e
--- /dev/null
+++ b/pkgs/applications/virtualization/podman/fix-edk2-aarch64-darwin.patch
@@ -0,0 +1,13 @@
+diff --git a/pkg/machine/qemu/options_darwin_arm64.go b/pkg/machine/qemu/options_darwin_arm64.go
+--- a/pkg/machine/qemu/options_darwin_arm64.go
++++ b/pkg/machine/qemu/options_darwin_arm64.go
+@@ -45,8 +45,7 @@ func getOvmfDir(imagePath, vmName string) string {
+  */
+ func getEdk2CodeFd(name string) string {
+ 	dirs := []string{
+-		"/usr/local/share/qemu",
+-		"/opt/homebrew/share/qemu",
++		"@out@/share/qemu",
+ 	}
+ 	for _, dir := range dirs {
+ 		fullpath := filepath.Join(dir, name)
