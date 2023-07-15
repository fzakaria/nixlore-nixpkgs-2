From: =?utf-8?q?Ga=C3=ABl_Reyrol?= <me@gaelreyrol.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pwru: init at 1.0.0
Date: Sat, 15 Jul 2023 12:08:08 +0000
Message-ID: <243638.patch.48510f7b3c72@nixpkgs.nixlore.dev>
In-Reply-To: <243638@nixpkgs.nixlore.dev>
References: <243638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243638/commits/48510f7b3c72f5de580cee047b92cd76210e53f8
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/pwru/default.nix        | 110 ++++++++++++++++++
 .../networking/pwru/fix-pcap-cmake.patch      |  37 ++++++
 pkgs/top-level/all-packages.nix               |   2 +
 3 files changed, 149 insertions(+)
 create mode 100644 pkgs/tools/networking/pwru/default.nix
 create mode 100644 pkgs/tools/networking/pwru/fix-pcap-cmake.patch

diff --git a/pkgs/tools/networking/pwru/default.nix b/pkgs/tools/networking/pwru/default.nix
new file mode 100644
index 000000000000..84dc2fa75922
--- /dev/null
+++ b/pkgs/tools/networking/pwru/default.nix
@@ -0,0 +1,110 @@
+{ lib
+, stdenv
+, buildGoModule
+, fetchFromGitHub
+, pkg-config
+, llvmPackages_13
+, flex
+, bison
+, buildPackages
+, testers
+, pwru
+}:
+
+let
+  inherit (stdenv.targetPlatform) system;
+  goArchs = {
+    "x86_64-linux" = "amd64";
+    "aarch64-linux" = "arm64";
+  };
+  goArch = goArchs.${system} or (throw "Unsupported platform ${system}");
+
+  pname = "pwru";
+  version = "1.0.0";
+  src = fetchFromGitHub {
+    owner = "cilium";
+    repo = "pwru";
+    rev = "v${version}";
+    hash = "sha256-9UMuHDPDL8nPdL6U+BHHSXvd0iDUigVOa5Tel7n5L4Q=";
+  };
+
+  libpcap = stdenv.mkDerivation {
+    pname = "${pname}-pcap";
+    inherit version src;
+
+    patches = [ ./fix-pcap-cmake.patch ];
+
+    sourceRoot = "source/libpcap";
+
+    nativeBuildInputs = [
+      pkg-config
+      buildPackages.cmake
+      flex
+      bison
+    ];
+
+    depsBuildBuild = [ buildPackages.stdenv.cc ];
+
+    cmakeFlags = [
+      "-DBUILD_SHARED_LIBS=OFF"
+      "-DDISABLE_LINUX_USBMON=ON"
+      "-DDISABLE_BLUETOOTH=ON"
+      "-DDISABLE_NETMAP=ON"
+      "-DDISABLE_DBUS=ON"
+      "-DBUILD_WITH_LIBNL=OFF"
+    ];
+  };
+in buildGoModule {
+  inherit pname version src;
+
+  # needed to build bpf libs
+  hardeningDisable = [ "stackprotector" ];
+
+  vendorHash = null;
+
+  CGO_ENABLED = 1;
+  CGO_LDFLAGS = "-static";
+
+  nativeBuildInputs = [
+    # only used for go generate
+    llvmPackages_13.clang
+    llvmPackages_13.libllvm
+  ];
+
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+
+  buildInputs = [ stdenv.cc.libc.static libpcap ];
+
+  preBuild = ''
+    echo "0-3" > system-cpu-possible
+    sed -i.bak vendor/github.com/cilium/ebpf/internal/cpu.go \
+      -e "s|/sys/devices/system/cpu/possible|$(realpath system-cpu-possible)|"
+
+    env TARGET_GOARCH=${goArch} \
+      go generate
+
+    mv vendor/github.com/cilium/ebpf/internal/cpu.go{.bak,}
+  '';
+
+  ldflags = [
+    "-w"
+    "-s"
+    "-linkmode=external"
+    "-X github.com/cilium/pwru/internal/pwru.Version=${version}"
+  ];
+
+  passthru.tests.version = testers.testVersion {
+    inherit version;
+    package = pwru;
+    command = "pwru --version";
+  };
+
+  meta = with lib; {
+    description = "eBPF-based Linux kernel networking debugger";
+    homepage = "https://github.com/cilium/pwru";
+    changelog = "https://github.com/cilium/pwru/releases/tag/v${version}";
+    license = licenses.asl20;
+    platforms = [ "x86_64-linux" "aarch64-linux" ];
+    maintainers = with maintainers; [ gaelreyrol ];
+  };
+}
diff --git a/pkgs/tools/networking/pwru/fix-pcap-cmake.patch b/pkgs/tools/networking/pwru/fix-pcap-cmake.patch
new file mode 100644
index 000000000000..463c4caa7f24
--- /dev/null
+++ b/pkgs/tools/networking/pwru/fix-pcap-cmake.patch
@@ -0,0 +1,37 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 58c5159..b3396f6 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -3244,7 +3244,7 @@ if(NOT MSVC)
+     set(prefix ${CMAKE_INSTALL_PREFIX})
+     set(exec_prefix "\${prefix}")
+     set(includedir "\${prefix}/include")
+-    set(libdir "\${exec_prefix}/${CMAKE_INSTALL_LIBDIR}")
++    set(libdir "\${CMAKE_INSTALL_LIBDIR}")
+ 
+     #
+     # If this is a platform where we need to have the .pc file and
+@@ -3343,23 +3343,6 @@ if(NOT MSVC)
+             set(MAN3PCAP ${MAN3PCAP} ${CMAKE_CURRENT_BINARY_DIR}/${MANPAGE})
+         endforeach(TEMPLATE_MANPAGE)
+         install(FILES ${MAN3PCAP} DESTINATION ${CMAKE_INSTALL_MANDIR}/man3)
+-        install_manpage_symlink(pcap_datalink_val_to_name.3pcap pcap_datalink_val_to_description.3pcap ${CMAKE_INSTALL_MANDIR}/man3)
+-        install_manpage_symlink(pcap_datalink_val_to_name.3pcap pcap_datalink_val_to_description_or_dlt.3pcap ${CMAKE_INSTALL_MANDIR}/man3)
+-        install_manpage_symlink(pcap_dump_open.3pcap pcap_dump_fopen.3pcap ${CMAKE_INSTALL_MANDIR}/man3)
+-        install_manpage_symlink(pcap_findalldevs.3pcap pcap_freealldevs.3pcap ${CMAKE_INSTALL_MANDIR}/man3)
+-        install_manpage_symlink(pcap_geterr.3pcap pcap_perror.3pcap ${CMAKE_INSTALL_MANDIR}/man3)
+-        install_manpage_symlink(pcap_inject.3pcap pcap_sendpacket.3pcap ${CMAKE_INSTALL_MANDIR}/man3)
+-        install_manpage_symlink(pcap_list_datalinks.3pcap pcap_free_datalinks.3pcap ${CMAKE_INSTALL_MANDIR}/man3)
+-        install_manpage_symlink(pcap_list_tstamp_types.3pcap pcap_free_tstamp_types.3pcap ${CMAKE_INSTALL_MANDIR}/man3)
+-        install_manpage_symlink(pcap_loop.3pcap pcap_dispatch.3pcap ${CMAKE_INSTALL_MANDIR}/man3)
+-        install_manpage_symlink(pcap_major_version.3pcap pcap_minor_version.3pcap ${CMAKE_INSTALL_MANDIR}/man3)
+-        install_manpage_symlink(pcap_next_ex.3pcap pcap_next.3pcap ${CMAKE_INSTALL_MANDIR}/man3)
+-        install_manpage_symlink(pcap_open_dead.3pcap pcap_open_dead_with_tstamp_precision.3pcap ${CMAKE_INSTALL_MANDIR}/man3)
+-        install_manpage_symlink(pcap_open_offline.3pcap pcap_open_offline_with_tstamp_precision.3pcap ${CMAKE_INSTALL_MANDIR}/man3)
+-        install_manpage_symlink(pcap_open_offline.3pcap pcap_fopen_offline.3pcap ${CMAKE_INSTALL_MANDIR}/man3)
+-        install_manpage_symlink(pcap_open_offline.3pcap pcap_fopen_offline_with_tstamp_precision.3pcap ${CMAKE_INSTALL_MANDIR}/man3)
+-        install_manpage_symlink(pcap_tstamp_type_val_to_name.3pcap pcap_tstamp_type_val_to_description.3pcap ${CMAKE_INSTALL_MANDIR}/man3)
+-        install_manpage_symlink(pcap_setnonblock.3pcap pcap_getnonblock.3pcap ${CMAKE_INSTALL_MANDIR}/man3)
+ 
+         set(MANFILE "")
+         foreach(TEMPLATE_MANPAGE ${MANFILE_EXPAND})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cb91a6413576..67c6b7459403 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -40196,6 +40196,8 @@ with pkgs;
 
   protocol = callPackage ../applications/networking/protocol { };
 
+  pwru = callPackage ../tools/networking/pwru { };
+
   pykms = callPackage ../tools/networking/pykms { };
 
   pyupgrade = with python3Packages; toPythonApplication pyupgrade;
