From: "Alain Zscheile" <zseri.devel@ytrizja.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcmu-runner: init at unstable-2022-02-21
Date: Sun, 04 Sep 2022 15:58:04 +0000
Message-ID: <189734.patch.4572118db03a@nixpkgs.nixlore.dev>
In-Reply-To: <189734@nixpkgs.nixlore.dev>
References: <189734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189734/commits/4572118db03ace592c148860121b6f661231e37f
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../os-specific/linux/tcmu-runner/default.nix | 73 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/os-specific/linux/tcmu-runner/default.nix

diff --git a/pkgs/os-specific/linux/tcmu-runner/default.nix b/pkgs/os-specific/linux/tcmu-runner/default.nix
new file mode 100644
index 000000000000..1d50c2528677
--- /dev/null
+++ b/pkgs/os-specific/linux/tcmu-runner/default.nix
@@ -0,0 +1,73 @@
+{ lib
+, stdenv
+, ceph
+, cmake
+, fetchFromGitHub
+, glib
+, glusterfs
+, gperftools
+, kmod
+, libnl
+, pcre
+, pkg-config
+, util-linuxMinimal
+, zlib
+, cephSupport ? true
+, glusterSupport ? true
+, systemdSupport ? true
+}:
+
+stdenv.mkDerivation rec {
+  pname = "tcmu-runner";
+  version = "unstable-2022-02-21";
+
+  src = fetchFromGitHub {
+    owner = "open-iscsi";
+    repo = "tcmu-runner";
+    rev = "364ae611ffdd7c8fb3d1e733563b636bf3b44ba6";
+    hash = "sha256-SxAkpOzNB7/csEVfC6ptyyxJ8lu3YnRGiZhk4DsJnBA=";
+  };
+
+  postPatch = ''
+    # fix install paths, as they are currently hardcoded
+    # see also: https://github.com/open-iscsi/tcmu-runner/issues/683
+    substituteInPlace CMakeLists.txt \
+      --replace " /etc" " \''${CMAKE_INSTALL_PREFIX}/etc" \
+      --replace " /usr/" " \''${CMAKE_INSTALL_PREFIX}/"
+    for i in *.conf_install.cmake.in; do
+      substituteInPlace "$i" \
+        --replace " \"/etc" " \"\''${CMAKE_INSTALL_PREFIX}/etc"
+    done
+    for i in *.service; do
+      substituteInPlace "$i" \
+        --replace "=/usr/bin/" "=/$out/bin/"
+    done
+    unset i
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    glib
+    gperftools # for tcmalloc
+    kmod
+    libnl
+    pcre
+    util-linuxMinimal # for libmount
+    zlib
+  ] ++ lib.optional cephSupport ceph
+    ++ lib.optional glusterSupport glusterfs;
+
+  cmakeFlags = lib.optionals systemdSupport [ "-DSUPPORT_SYSTEMD=ON" ];
+
+  meta = with lib; {
+    description = "A daemon that handles the userspace side of the LIO TCM-User backstore";
+    homepage = "https://github.com/open-iscsi/tcmu-runner";
+    maintainers = with maintainers; [ zseri ];
+    license = with licenses; [ asl20 lgpl21 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8635bb41ce72..ddc7b4538ae1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4715,6 +4715,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
+  tcmu-runner = callPackage ../os-specific/linux/tcmu-runner { };
+
   xlogo = callPackage ../tools/X11/xlogo { };
 
   xmlbeans = callPackage ../tools/misc/xmlbeans { };
