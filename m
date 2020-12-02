From: =?utf-8?q?C=C3=A2ju_Mihai-Drosi?= <cajum.bugs@yandex.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxd: Add VMs support and refactoring
Date: Wed, 02 Dec 2020 04:58:42 +0000
Message-ID: <105651.patch.ef5bffcf1a68@nixpkgs.nixlore.dev>
In-Reply-To: <105651@nixpkgs.nixlore.dev>
References: <105651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105651/commits/ef5bffcf1a685faf943b6de5a2f46ac6f19fcb91
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Moved the code for lxd-agent into a separate file
* lxd-agent is now staically linked, as required for
  being copied into vms
* Moved the code for lxd into a separate file represeting
  the unwraped exeuctable. So that we don't have to build
  lxd more than once for various configurations
* The lxd package is now a wrapper around lxd, lxd-agent
  and various dependencies
---
 pkgs/tools/admin/lxd/default.nix   | 69 +++++++++++++++---------------
 pkgs/tools/admin/lxd/lxd-agent.nix | 28 ++++++++++++
 pkgs/tools/admin/lxd/lxd.nix       | 49 +++++++++++++++++++++
 3 files changed, 112 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/tools/admin/lxd/lxd-agent.nix
 create mode 100644 pkgs/tools/admin/lxd/lxd.nix

diff --git a/pkgs/tools/admin/lxd/default.nix b/pkgs/tools/admin/lxd/default.nix
index 417e01a325d3..17e7b640f931 100644
--- a/pkgs/tools/admin/lxd/default.nix
+++ b/pkgs/tools/admin/lxd/default.nix
@@ -1,12 +1,13 @@
-{ lib, hwdata, pkg-config, lxc, buildGoPackage, fetchurl
+{ lib, symlinkJoin, fetchurl, callPackage
 , makeWrapper, acl, rsync, gnutar, xz, btrfs-progs, gzip, dnsmasq
-, squashfsTools, iproute2, iptables, ebtables, iptables-nftables-compat, libcap
-, libco-canonical, dqlite, raft-canonical, sqlite-replication, udev
+, squashfsTools, iproute2, iptables, ebtables, iptables-nftables-compat
+, qemu_kvm, qemu-utils, OVMF-secureBoot
 , writeShellScriptBin, apparmor-profiles, apparmor-parser
 , criu
 , bash
 , installShellFiles
 , nftablesSupport ? false
+, useQemu ? false
 }:
 
 let
@@ -15,52 +16,52 @@ let
   else
     [ iptables ebtables ];
 
-in
-buildGoPackage rec {
   pname = "lxd";
   version = "4.13";
 
-  goPackagePath = "github.com/lxc/lxd";
-
   src = fetchurl {
     url = "https://github.com/lxc/lxd/releases/download/${pname}-${version}/${pname}-${version}.tar.gz";
     sha256 = "0w2r80wf86jijgfxbkv06lgfhz4p2aaidsqd96bx3q1382nrbzcf";
   };
 
-  postPatch = ''
-    substituteInPlace shared/usbid/load.go \
-      --replace "/usr/share/misc/usb.ids" "${hwdata}/share/hwdata/usb.ids"
-  '';
+  lxdAgent = callPackage ./lxd-agent.nix {
+    inherit src version;
+  };
+
+  lxdBin = callPackage ./lxd.nix {
+    inherit src version;
+  };
 
-  preBuild = ''
-    # unpack vendor
-    pushd go/src/github.com/lxc/lxd
-    rm _dist/src/github.com/lxc/lxd
-    cp -r _dist/src/* ../../..
-    popd
+  apparmor_parser = writeShellScriptBin "apparmor_parser" ''
+    exec '${apparmor-parser}/bin/apparmor_parser' -I '${apparmor-profiles}/etc/apparmor.d' "$@"
   '';
 
-  buildFlags = [ "-tags libsqlite3" ];
+  binPath = lib.makeBinPath (
+    networkPkgs
+    ++ [ acl rsync gnutar xz btrfs-progs gzip dnsmasq squashfsTools iproute2 bash criu ]
+    ++ lib.optionals useQemu [ qemu-utils qemu_kvm lxdAgent ]
+    ++ [ apparmor_parser ]
+    ++ [ "$out" ]
+  );
 
-  postInstall = ''
-    # test binaries, code generation
-    rm $out/bin/{deps,macaroon-identity,generate}
+in
+symlinkJoin {
+  name = "${pname}-${version}";
 
-    wrapProgram $out/bin/lxd --prefix PATH : ${lib.makeBinPath (
-      networkPkgs
-      ++ [ acl rsync gnutar xz btrfs-progs gzip dnsmasq squashfsTools iproute2 bash criu ]
-      ++ [ (writeShellScriptBin "apparmor_parser" ''
-             exec '${apparmor-parser}/bin/apparmor_parser' -I '${apparmor-profiles}/etc/apparmor.d' "$@"
-           '') ]
-      )
-    }
+  paths = [ lxdBin ];
 
-    installShellCompletion --bash --name lxd go/src/github.com/lxc/lxd/scripts/bash/lxd-client
-  '';
+  postBuild = "wrapProgram $out/bin/lxd --prefix PATH : ${binPath}"
+    + lib.optionalString useQemu " --set LXD_OVMF_PATH $out/share/OVMF"
+    + lib.optionalString useQemu ''
+
+      mkdir -p $out/share/OVMF
+
+      ln -s ${OVMF-secureBoot.fd}/FV/OVMF_CODE.fd $out/share/OVMF/OVMF_CODE.fd
+      ln -s ${OVMF-secureBoot.fd}/FV/OVMF_VARS.fd $out/share/OVMF/OVMF_VARS.fd
+      ln -s ${OVMF-secureBoot.fd}/FV/OVMF_VARS.fd $out/share/OVMF/OVMF_VARS.ms.fd
+    '';
 
-  nativeBuildInputs = [ installShellFiles pkg-config makeWrapper ];
-  buildInputs = [ lxc acl libcap libco-canonical.dev dqlite.dev
-                  raft-canonical.dev sqlite-replication udev.dev ];
+  nativeBuildInputs = [ makeWrapper ];
 
   meta = with lib; {
     description = "Daemon based on liblxc offering a REST API to manage containers";
diff --git a/pkgs/tools/admin/lxd/lxd-agent.nix b/pkgs/tools/admin/lxd/lxd-agent.nix
new file mode 100644
index 000000000000..102a0387224c
--- /dev/null
+++ b/pkgs/tools/admin/lxd/lxd-agent.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildGoPackage
+, src, version
+}:
+
+buildGoPackage rec {
+  inherit version src;
+
+  pname = "lxd-agent";
+
+  goPackagePath = "github.com/lxc/lxd";
+
+  buildFlags = [ "-ldflags=-extldflags=-static" "-ldflags=-s" "-ldflags=-w" ];
+
+  subPackages = [ "lxd-agent" ];
+
+  preConfigure = ''
+    export CGO_ENABLED=0
+  '';
+
+  preBuild = ''
+    # unpack vendor
+    pushd go/src/github.com/lxc/lxd
+    rm _dist/src/github.com/lxc/lxd
+    cp -r _dist/src/* ../../..
+    popd
+  '';
+}
diff --git a/pkgs/tools/admin/lxd/lxd.nix b/pkgs/tools/admin/lxd/lxd.nix
new file mode 100644
index 000000000000..caf616086c4c
--- /dev/null
+++ b/pkgs/tools/admin/lxd/lxd.nix
@@ -0,0 +1,49 @@
+{ lib
+, buildGoPackage
+, installShellFiles
+, pkg-config
+, hwdata, lxc, acl, libcap, libco-canonical, dqlite
+, raft-canonical, sqlite-replication, udev
+, src, version
+}:
+
+buildGoPackage rec {
+  inherit version src;
+
+  pname = "lxd-unwrapped";
+
+  goPackagePath = "github.com/lxc/lxd";
+
+  postPatch = ''
+    substituteInPlace shared/usbid/load.go \
+      --replace "/usr/share/misc/usb.ids" "${hwdata}/share/hwdata/usb.ids"
+  '';
+
+  preBuild = ''
+    # unpack vendor
+    pushd go/src/github.com/lxc/lxd
+    rm _dist/src/github.com/lxc/lxd
+    cp -r _dist/src/* ../../..
+    popd
+  '';
+
+  buildFlags = [ "-tags libsqlite3" ];
+
+  postInstall = ''
+    installShellCompletion --bash --name lxd go/src/github.com/lxc/lxd/scripts/bash/lxd-client
+  '';
+
+  subPackages = [ "fuidshift" "lxc" "lxc-to-lxd" "lxd" "lxd-benchmark" "lxd-p2c" ];
+
+  nativeBuildInputs = [ installShellFiles pkg-config ];
+  buildInputs = [ lxc acl libcap libco-canonical.dev dqlite.dev
+                  raft-canonical.dev sqlite-replication udev.dev ];
+
+  meta = with lib; {
+    description = "Daemon based on liblxc offering a REST API to manage containers";
+    homepage = "https://linuxcontainers.org/lxd/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ fpletz wucke13 ];
+    platforms = platforms.linux;
+  };
+}
