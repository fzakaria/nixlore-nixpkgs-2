From: "Astrid Yu" <astrid@astrid.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lxd: Add VM support
Date: Fri, 01 Apr 2022 19:20:41 +0000
Message-ID: <166858.patch.29e435f09885@nixpkgs.nixlore.dev>
In-Reply-To: <166858@nixpkgs.nixlore.dev>
References: <166858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166858/commits/29e435f098859d634d9c9370fb824c0d1ed3ed01
X-GitHub-Login: ifd3f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix        |   1 +
 nixos/tests/lxd-nftables.nix     |   2 +-
 nixos/tests/lxd-qemu.nix         | 119 +++++++++++++++++++++++++++++++
 nixos/tests/lxd.nix              |   3 +-
 pkgs/tools/admin/lxd/default.nix | 115 +++++++++++++++--------------
 5 files changed, 186 insertions(+), 54 deletions(-)
 create mode 100644 nixos/tests/lxd-qemu.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index bb3d50d9a78c..4877beb76ba5 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -350,6 +350,7 @@ in {
   loki = handleTest ./loki.nix {};
   lvm2 = handleTest ./lvm2 {};
   lxd = handleTest ./lxd.nix {};
+  lxd-qemu = handleTest ./lxd-qemu.nix {};
   lxd-nftables = handleTest ./lxd-nftables.nix {};
   lxd-image-server = handleTest ./lxd-image-server.nix {};
   #logstash = handleTest ./logstash.nix {};
diff --git a/nixos/tests/lxd-nftables.nix b/nixos/tests/lxd-nftables.nix
index 293065001567..d9425c511e10 100644
--- a/nixos/tests/lxd-nftables.nix
+++ b/nixos/tests/lxd-nftables.nix
@@ -9,7 +9,7 @@ import ./make-test-python.nix ({ pkgs, ...} : {
   name = "lxd-nftables";
 
   meta = with pkgs.lib.maintainers; {
-    maintainers = [ patryk27 ];
+    maintainers = [ patryk27 ifd3f ];
   };
 
   nodes.machine = { lib, ... }: {
diff --git a/nixos/tests/lxd-qemu.nix b/nixos/tests/lxd-qemu.nix
new file mode 100644
index 000000000000..4d2c624664bd
--- /dev/null
+++ b/nixos/tests/lxd-qemu.nix
@@ -0,0 +1,119 @@
+# This tests LXD with useQemu enabled.
+# For now, it tests the same functionality, just with the modified package
+# to ensure nothing broke.
+# Eventually, we will test for VM capabilities.
+
+import ./make-test-python.nix ({ pkgs, lib, ... } :
+
+let
+  lxd-image = import ../release.nix {
+    configuration = {
+      # Building documentation makes the test unnecessarily take a longer time:
+      documentation.enable = lib.mkForce false;
+
+      # Our tests require `grep` & friends:
+      environment.systemPackages = with pkgs; [ busybox ];
+    };
+  };
+
+  lxd-image-metadata = lxd-image.lxdMeta.${pkgs.stdenv.hostPlatform.system};
+  lxd-image-rootfs = lxd-image.lxdImage.${pkgs.stdenv.hostPlatform.system};
+
+in {
+  name = "lxd";
+
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ patryk27 ifd3f ];
+  };
+
+  nodes.machine = { pkgs, lib, ... }: {
+    virtualisation = {
+      diskSize = 4096;
+
+      # Since we're testing `limits.cpu`, we've gotta have a known number of
+      # cores to lean on
+      cores = 2;
+
+      # Ditto, for `limits.memory`
+      memorySize = 512;
+
+      lxc.lxcfs.enable = true;
+      lxd.enable = true;
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("sockets.target")
+    machine.wait_for_unit("lxd.service")
+    machine.wait_for_file("/var/lib/lxd/unix.socket")
+
+    # It takes additional second for lxd to settle
+    machine.sleep(1)
+
+    # lxd expects the pool's directory to already exist
+    machine.succeed("mkdir /var/lxd-pool")
+
+    machine.succeed(
+        "cat ${./common/lxd/config.yaml} | lxd init --preseed"
+    )
+
+    machine.succeed(
+        "lxc image import ${lxd-image-metadata}/*/*.tar.xz ${lxd-image-rootfs}/*/*.tar.xz --alias nixos"
+    )
+
+    with subtest("Container can be managed"):
+        machine.succeed("lxc launch nixos container")
+        machine.sleep(5)
+        machine.succeed("echo true | lxc exec container /run/current-system/sw/bin/bash -")
+        machine.succeed("lxc exec container true")
+        machine.succeed("lxc delete -f container")
+
+    with subtest("Container is mounted with lxcfs inside"):
+        machine.succeed("lxc launch nixos container")
+        machine.sleep(5)
+
+        ## ---------- ##
+        ## limits.cpu ##
+
+        machine.succeed("lxc config set container limits.cpu 1")
+        machine.succeed("lxc restart container")
+        machine.sleep(5)
+
+        assert (
+            "1"
+            == machine.succeed("lxc exec container grep -- -c ^processor /proc/cpuinfo").strip()
+        )
+
+        machine.succeed("lxc config set container limits.cpu 2")
+        machine.succeed("lxc restart container")
+        machine.sleep(5)
+
+        assert (
+            "2"
+            == machine.succeed("lxc exec container grep -- -c ^processor /proc/cpuinfo").strip()
+        )
+
+        ## ------------- ##
+        ## limits.memory ##
+
+        machine.succeed("lxc config set container limits.memory 64MB")
+        machine.succeed("lxc restart container")
+        machine.sleep(5)
+
+        assert (
+            "MemTotal:          62500 kB"
+            == machine.succeed("lxc exec container grep -- MemTotal /proc/meminfo").strip()
+        )
+
+        machine.succeed("lxc config set container limits.memory 128MB")
+        machine.succeed("lxc restart container")
+        machine.sleep(5)
+
+        assert (
+            "MemTotal:         125000 kB"
+            == machine.succeed("lxc exec container grep -- MemTotal /proc/meminfo").strip()
+        )
+
+        machine.succeed("lxc delete -f container")
+  '';
+})
diff --git a/nixos/tests/lxd.nix b/nixos/tests/lxd.nix
index 2c2c19e0eecf..0fc724f24549 100644
--- a/nixos/tests/lxd.nix
+++ b/nixos/tests/lxd.nix
@@ -18,7 +18,7 @@ in {
   name = "lxd";
 
   meta = with pkgs.lib.maintainers; {
-    maintainers = [ patryk27 ];
+    maintainers = [ patryk27 ifd3f ];
   };
 
   nodes.machine = { lib, ... }: {
@@ -34,6 +34,7 @@ in {
 
       lxc.lxcfs.enable = true;
       lxd.enable = true;
+      lxd.package = pkgs.lxd.override { useQemu = false; };
     };
   };
 
diff --git a/pkgs/tools/admin/lxd/default.nix b/pkgs/tools/admin/lxd/default.nix
index 348760fb3e88..bf81051e72c5 100644
--- a/pkgs/tools/admin/lxd/default.nix
+++ b/pkgs/tools/admin/lxd/default.nix
@@ -1,39 +1,11 @@
-{ lib
-, hwdata
-, pkg-config
-, lxc
-, buildGoModule
-, fetchurl
-, makeWrapper
-, acl
-, rsync
-, gnutar
-, xz
-, btrfs-progs
-, gzip
-, dnsmasq
-, attr
-, squashfsTools
-, iproute2
-, iptables
-, libcap
-, dqlite
-, raft-canonical
-, sqlite-replication
-, udev
-, writeShellScriptBin
-, apparmor-profiles
-, apparmor-parser
-, criu
-, bash
-, installShellFiles
-, nixosTests
-}:
-
-buildGoModule rec {
-  pname = "lxd";
+{ lib, hwdata, pkg-config, lxc, buildGoModule, fetchurl, makeWrapper, acl, rsync
+, gnutar, xz, btrfs-progs, gzip, dnsmasq, attr, squashfsTools, iproute2
+, iptables, libcap, dqlite, raft-canonical, sqlite-replication, udev
+, writeShellScriptBin, apparmor-profiles, apparmor-parser, criu, bash
+, callPackage, installShellFiles, linkFarm, qemu_kvm, qemu-utils, OVMFFull
+, nixosTests, useQemu ? true }:
+let
   version = "5.8";
-
   src = fetchurl {
     urls = [
       "https://linuxcontainers.org/downloads/lxd/lxd-${version}.tar.gz"
@@ -42,6 +14,47 @@ buildGoModule rec {
     sha256 = "sha256-mYyDYO8k4MVoNa8xfp1vH2nyuhNsDJ93s9F5hjaMftk=";
   };
 
+  binPath = [
+    acl
+    attr
+    bash
+    btrfs-progs
+    criu
+    dnsmasq
+    gnutar
+    gzip
+    iproute2
+    iptables
+    rsync
+    squashfsTools
+    xz
+
+    (writeShellScriptBin "apparmor_parser" ''
+      exec '${apparmor-parser}/bin/apparmor_parser' -I '${apparmor-profiles}/etc/apparmor.d' "$@"
+    '')
+  ] ++ (lib.optionals useQemu [ qemu-utils qemu_kvm ]);
+
+  firmware = linkFarm "lxd-firmware" [
+    {
+      name = "share/OVMF/OVMF_CODE.fd";
+      path = "${OVMFFull.fd}/FV/OVMF_CODE.fd";
+    }
+    {
+      name = "share/OVMF/OVMF_VARS.fd";
+      path = "${OVMFFull.fd}/FV/OVMF_VARS.fd";
+    }
+    {
+      name = "share/OVMF/OVMF_VARS.ms.fd";
+      path = "${OVMFFull.fd}/FV/OVMF_VARS.fd";
+    }
+  ];
+
+  LXD_OVMF_PATH = "${firmware}/share/OVMF";
+
+in buildGoModule rec {
+  pname = "lxd";
+  inherit src version;
+
   vendorSha256 = null;
 
   postPatch = ''
@@ -70,41 +83,39 @@ buildGoModule rec {
     export CGO_LDFLAGS_ALLOW="(-Wl,-wrap,pthread_create)|(-Wl,-z,now)"
   '';
 
-  preCheck =
-    let skippedTests = [
+  preCheck = let
+    skippedTests = [
       "TestValidateConfig"
       "TestConvertNetworkConfig"
       "TestConvertStorageConfig"
       "TestSnapshotCommon"
       "TestContainerTestSuite"
-    ]; in
-    ''
-      # Disable tests requiring local operations
-      buildFlagsArray+=("-run" "[^(${builtins.concatStringsSep "|" skippedTests})]")
-    '';
+    ];
+  in ''
+    # Disable tests requiring local operations
+    buildFlagsArray+=("-run" "[^(${
+      builtins.concatStringsSep "|" skippedTests
+    })]")
+  '';
 
   postInstall = ''
-    wrapProgram $out/bin/lxd --prefix PATH : ${lib.makeBinPath (
-      [ iptables ]
-      ++ [ acl rsync gnutar xz btrfs-progs gzip dnsmasq squashfsTools iproute2 bash criu attr ]
-      ++ [ (writeShellScriptBin "apparmor_parser" ''
-             exec '${apparmor-parser}/bin/apparmor_parser' -I '${apparmor-profiles}/etc/apparmor.d' "$@"
-           '') ]
-      )
+    wrapProgram $out/bin/lxd --prefix PATH : ${lib.makeBinPath binPath} ${
+      lib.optionalString useQemu " --set LXD_OVMF_PATH ${LXD_OVMF_PATH}"
     }
 
     installShellCompletion --bash --name lxd ./scripts/bash/lxd-client
   '';
 
-  passthru.tests.lxd = nixosTests.lxd;
-  passthru.tests.lxd-nftables = nixosTests.lxd-nftables;
+  passthru.tests = {
+    inherit (nixosTests) lxd lxd-nftables lxd-qemu;
+  };
 
   meta = with lib; {
     description = "Daemon based on liblxc offering a REST API to manage containers";
     homepage = "https://linuxcontainers.org/lxd/";
     changelog = "https://github.com/lxc/lxd/releases/tag/lxd-${version}";
     license = licenses.asl20;
-    maintainers = with maintainers; [ marsam ];
+    maintainers = with maintainers; [ marsam ifd3f ];
     platforms = platforms.linux;
   };
 }
