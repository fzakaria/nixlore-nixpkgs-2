From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lxd: move to applications/virtualization
Date: Wed, 14 Dec 2022 04:29:55 +0000
Message-ID: <206016.patch.a3aaba2516c0@nixpkgs.nixlore.dev>
In-Reply-To: <206016@nixpkgs.nixlore.dev>
References: <206016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206016/commits/a3aaba2516c02e43a003701f8f7abda92021d78c
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/lxd/default.nix            | 110 ++++++++++++++++++
 pkgs/tools/admin/lxd/default.nix              | 110 ------------------
 pkgs/top-level/all-packages.nix               |   2 +-
 3 files changed, 111 insertions(+), 111 deletions(-)
 create mode 100644 pkgs/applications/virtualization/lxd/default.nix
 delete mode 100644 pkgs/tools/admin/lxd/default.nix

diff --git a/pkgs/applications/virtualization/lxd/default.nix b/pkgs/applications/virtualization/lxd/default.nix
new file mode 100644
index 000000000000..348760fb3e88
--- /dev/null
+++ b/pkgs/applications/virtualization/lxd/default.nix
@@ -0,0 +1,110 @@
+{ lib
+, hwdata
+, pkg-config
+, lxc
+, buildGoModule
+, fetchurl
+, makeWrapper
+, acl
+, rsync
+, gnutar
+, xz
+, btrfs-progs
+, gzip
+, dnsmasq
+, attr
+, squashfsTools
+, iproute2
+, iptables
+, libcap
+, dqlite
+, raft-canonical
+, sqlite-replication
+, udev
+, writeShellScriptBin
+, apparmor-profiles
+, apparmor-parser
+, criu
+, bash
+, installShellFiles
+, nixosTests
+}:
+
+buildGoModule rec {
+  pname = "lxd";
+  version = "5.8";
+
+  src = fetchurl {
+    urls = [
+      "https://linuxcontainers.org/downloads/lxd/lxd-${version}.tar.gz"
+      "https://github.com/lxc/lxd/releases/download/lxd-${version}/lxd-${version}.tar.gz"
+    ];
+    sha256 = "sha256-mYyDYO8k4MVoNa8xfp1vH2nyuhNsDJ93s9F5hjaMftk=";
+  };
+
+  vendorSha256 = null;
+
+  postPatch = ''
+    substituteInPlace shared/usbid/load.go \
+      --replace "/usr/share/misc/usb.ids" "${hwdata}/share/hwdata/usb.ids"
+  '';
+
+  excludedPackages = [ "test" "lxd/db/generate" ];
+
+  nativeBuildInputs = [ installShellFiles pkg-config makeWrapper ];
+  buildInputs = [
+    lxc
+    acl
+    libcap
+    dqlite.dev
+    raft-canonical.dev
+    sqlite-replication
+    udev.dev
+  ];
+
+  ldflags = [ "-s" "-w" ];
+  tags = [ "libsqlite3" ];
+
+  preBuild = ''
+    # required for go-dqlite. See: https://github.com/lxc/lxd/pull/8939
+    export CGO_LDFLAGS_ALLOW="(-Wl,-wrap,pthread_create)|(-Wl,-z,now)"
+  '';
+
+  preCheck =
+    let skippedTests = [
+      "TestValidateConfig"
+      "TestConvertNetworkConfig"
+      "TestConvertStorageConfig"
+      "TestSnapshotCommon"
+      "TestContainerTestSuite"
+    ]; in
+    ''
+      # Disable tests requiring local operations
+      buildFlagsArray+=("-run" "[^(${builtins.concatStringsSep "|" skippedTests})]")
+    '';
+
+  postInstall = ''
+    wrapProgram $out/bin/lxd --prefix PATH : ${lib.makeBinPath (
+      [ iptables ]
+      ++ [ acl rsync gnutar xz btrfs-progs gzip dnsmasq squashfsTools iproute2 bash criu attr ]
+      ++ [ (writeShellScriptBin "apparmor_parser" ''
+             exec '${apparmor-parser}/bin/apparmor_parser' -I '${apparmor-profiles}/etc/apparmor.d' "$@"
+           '') ]
+      )
+    }
+
+    installShellCompletion --bash --name lxd ./scripts/bash/lxd-client
+  '';
+
+  passthru.tests.lxd = nixosTests.lxd;
+  passthru.tests.lxd-nftables = nixosTests.lxd-nftables;
+
+  meta = with lib; {
+    description = "Daemon based on liblxc offering a REST API to manage containers";
+    homepage = "https://linuxcontainers.org/lxd/";
+    changelog = "https://github.com/lxc/lxd/releases/tag/lxd-${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ marsam ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/tools/admin/lxd/default.nix b/pkgs/tools/admin/lxd/default.nix
deleted file mode 100644
index 348760fb3e88..000000000000
--- a/pkgs/tools/admin/lxd/default.nix
+++ /dev/null
@@ -1,110 +0,0 @@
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
-  version = "5.8";
-
-  src = fetchurl {
-    urls = [
-      "https://linuxcontainers.org/downloads/lxd/lxd-${version}.tar.gz"
-      "https://github.com/lxc/lxd/releases/download/lxd-${version}/lxd-${version}.tar.gz"
-    ];
-    sha256 = "sha256-mYyDYO8k4MVoNa8xfp1vH2nyuhNsDJ93s9F5hjaMftk=";
-  };
-
-  vendorSha256 = null;
-
-  postPatch = ''
-    substituteInPlace shared/usbid/load.go \
-      --replace "/usr/share/misc/usb.ids" "${hwdata}/share/hwdata/usb.ids"
-  '';
-
-  excludedPackages = [ "test" "lxd/db/generate" ];
-
-  nativeBuildInputs = [ installShellFiles pkg-config makeWrapper ];
-  buildInputs = [
-    lxc
-    acl
-    libcap
-    dqlite.dev
-    raft-canonical.dev
-    sqlite-replication
-    udev.dev
-  ];
-
-  ldflags = [ "-s" "-w" ];
-  tags = [ "libsqlite3" ];
-
-  preBuild = ''
-    # required for go-dqlite. See: https://github.com/lxc/lxd/pull/8939
-    export CGO_LDFLAGS_ALLOW="(-Wl,-wrap,pthread_create)|(-Wl,-z,now)"
-  '';
-
-  preCheck =
-    let skippedTests = [
-      "TestValidateConfig"
-      "TestConvertNetworkConfig"
-      "TestConvertStorageConfig"
-      "TestSnapshotCommon"
-      "TestContainerTestSuite"
-    ]; in
-    ''
-      # Disable tests requiring local operations
-      buildFlagsArray+=("-run" "[^(${builtins.concatStringsSep "|" skippedTests})]")
-    '';
-
-  postInstall = ''
-    wrapProgram $out/bin/lxd --prefix PATH : ${lib.makeBinPath (
-      [ iptables ]
-      ++ [ acl rsync gnutar xz btrfs-progs gzip dnsmasq squashfsTools iproute2 bash criu attr ]
-      ++ [ (writeShellScriptBin "apparmor_parser" ''
-             exec '${apparmor-parser}/bin/apparmor_parser' -I '${apparmor-profiles}/etc/apparmor.d' "$@"
-           '') ]
-      )
-    }
-
-    installShellCompletion --bash --name lxd ./scripts/bash/lxd-client
-  '';
-
-  passthru.tests.lxd = nixosTests.lxd;
-  passthru.tests.lxd-nftables = nixosTests.lxd-nftables;
-
-  meta = with lib; {
-    description = "Daemon based on liblxc offering a REST API to manage containers";
-    homepage = "https://linuxcontainers.org/lxd/";
-    changelog = "https://github.com/lxc/lxd/releases/tag/lxd-${version}";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ marsam ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e35f80aa819c..04a4238e3372 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9323,7 +9323,7 @@ with pkgs;
     autoreconfHook = buildPackages.autoreconfHook269;
   };
   lxcfs = callPackage ../os-specific/linux/lxcfs { };
-  lxd = callPackage ../tools/admin/lxd { };
+  lxd = callPackage ../applications/virtualization/lxd { };
 
   lxd-image-server = callPackage ../tools/virtualization/lxd-image-server { };
 
