From: "milahu" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] create nullfs/default.nix
Date: Mon, 29 Mar 2021 17:04:04 +0000
Message-ID: <117955.patch.814bdfc25a10@nixpkgs.nixlore.dev>
In-Reply-To: <117955@nixpkgs.nixlore.dev>
References: <117955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117955/commits/814bdfc25a101496f3c01d87ea7f5b25fd0ebbbd
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/nullfs/default.nix | 49 +++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/tools/filesystems/nullfs/default.nix

diff --git a/pkgs/tools/filesystems/nullfs/default.nix b/pkgs/tools/filesystems/nullfs/default.nix
new file mode 100644
index 000000000000..149fca193aec
--- /dev/null
+++ b/pkgs/tools/filesystems/nullfs/default.nix
@@ -0,0 +1,49 @@
+{ lib, stdenv, fetchFromGitHub, kernel }:
+stdenv.mkDerivation rec {
+  pname = "nullfs";
+  version = "0.3-git";
+  # why rename from nullfsvfs to nullfs?
+  # * shorter
+  # * the module name is nullfs
+  # * this is an improved version of https://github.com/xrgtn/nullfs
+  name = "${pname}-${version}+linux-${kernel.version}";
+  moduleName = "nullfs";
+  meta = with lib; {
+    description = "a virtual black hole file system that behaves like /dev/null";
+    longDescription = ''
+      usage:
+      modprobe nullfs
+      mkdir /tmp/nullfs
+      mount -t nullfs nullfs /tmp/nullfs
+    '';
+    homepage = "https://github.com/abbbi/nullfsvfs";
+    license = licenses.gpl1;
+    platforms = platforms.linux;
+  };
+  src = fetchFromGitHub {
+    owner = "abbbi";
+    repo = "nullfsvfs";
+    rev = "802930fb0e66c3e0ba7c81f2c87caa1dcd874b3f";
+    sha256 = "13qqc29jaa9s8hb7bvkrv4vfzy9cfmjdpmd4rysppi8x6cdlzhva";
+  };
+  hardeningDisable = [ "pic" "format" ];
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+  buildPhase = ''
+    # workaround for 'permission denied' with M="$src"
+    mkdir "$out"
+    cp -r "$src" "$out/build"
+    chmod +w "$out/build"
+    make -C "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build" M="$out/build" modules
+  '';
+  installPhase = ''
+    # install to initrd
+    #make -C "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build" M="$out/build" INSTALL_MOD_PATH="$out" modules_install
+    # install to userspace
+    mkdir -p $out/lib/modules/${kernel.modDirVersion}/extra
+    xz $out/build/${moduleName}.ko
+    mv $out/build/${moduleName}.ko.xz $out/lib/modules/${kernel.modDirVersion}/extra/
+    # remove temp files
+    chmod -R +w $out/build
+    rm -rf $out/build
+  '';
+}
