From: "8aed" <140662578+8aed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] shufflecake: init at 0.4.0
Date: Wed, 26 Jul 2023 23:52:39 +0000
Message-ID: <245627.patch.6f5c5cac190c@nixpkgs.nixlore.dev>
In-Reply-To: <245627@nixpkgs.nixlore.dev>
References: <245627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245627/commits/6f5c5cac190ca8d2213fb0d55117a281af40affd
X-GitHub-Login: 8aed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../os-specific/linux/shufflecake/default.nix | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/os-specific/linux/shufflecake/default.nix

diff --git a/pkgs/os-specific/linux/shufflecake/default.nix b/pkgs/os-specific/linux/shufflecake/default.nix
new file mode 100644
index 000000000000..554730f771ad
--- /dev/null
+++ b/pkgs/os-specific/linux/shufflecake/default.nix
@@ -0,0 +1,37 @@
+{ stdenv, lib, fetchFromGitHub, kernel, kmod, lvm2, libgcrypt }:
+
+stdenv.mkDerivation rec {
+  pname = "shufflecake";
+  version = "0.4.0";
+  src = builtins.fetchGit {
+    url = "https://codeberg.org/shufflecake/shufflecake-c.git";
+    ref = "refs/tags/v${version}";
+  };
+
+  hardeningDisable = [ "pic" "format" ];
+  makeFlags = [
+    "KERNELRELEASE=${kernel.modDirVersion}"
+    "KERNEL_DIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "INSTALL_MOD_PATH=$(out)"
+  ];
+
+  installPhase = ''
+    make -C dm-sflc install \
+      KERNELRELEASE=${kernel.modDirVersion} \
+      KERNEL_DIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build \
+      INSTALL_MOD_PATH=$out
+    mkdir $out/bin
+    cp ./shufflecake $out/bin
+  '';
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+  buildInputs = [ lvm2 libgcrypt ];
+
+  meta = with lib; {
+    description = "Shufflecake is a plausible deniability (hidden storage) layer for Linux.";
+    homepage = "https://codeberg.org/shufflecake/shufflecake-c.git";
+    license = licenses.gpl2;
+    maintainers = [ maintainers."8aed" ];
+    platforms = platforms.linux;
+  };
+}
