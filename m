From: "Nianqing Yao" <imbearchild@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] incus: init at 0.1
Date: Wed, 11 Oct 2023 03:44:21 +0000
Message-ID: <260344.patch.a8b796bdf53b@nixpkgs.nixlore.dev>
In-Reply-To: <260344@nixpkgs.nixlore.dev>
References: <260344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260344/commits/a8b796bdf53b5194dd3363be19dc05eeaa34697e
X-GitHub-Login: ImBearChild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/incus/package.nix | 87 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 +
 2 files changed, 89 insertions(+)
 create mode 100644 pkgs/by-name/in/incus/package.nix

diff --git a/pkgs/by-name/in/incus/package.nix b/pkgs/by-name/in/incus/package.nix
new file mode 100644
index 000000000000..ab8a1f10f98c
--- /dev/null
+++ b/pkgs/by-name/in/incus/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  hwdata,
+  pkg-config,
+  lxc,
+  buildGoModule,
+  fetchurl,
+  acl,
+  libcap,
+  cowsql,
+  raft-canonical,
+  sqlite,
+  udev,
+  installShellFiles,
+  nixosTests,
+  gitUpdater,
+  callPackage,
+}:
+buildGoModule rec {
+  pname = "incus";
+  version = "0.1";
+
+  src = fetchurl {
+    url = "https://github.com/lxc/incus/releases/download/incus-${version}/incus-${version}.tar.gz";
+    hash = "sha256-dxtvQ442n3Keqqbf2TjxTcyN4J28naI8fIDG0U8CZTs=";
+  };
+
+  vendorHash = null;
+
+  postPatch = ''
+    substituteInPlace internal/usbid/load.go \
+      --replace "/usr/share/misc/usb.ids" "${hwdata}/share/hwdata/usb.ids"
+  '';
+
+  excludedPackages = ["test" "incus/internal/server/db/generate" "incus-agent" "incus-migrate" "cmd/lxd-to-incus"];
+
+  nativeBuildInputs = [installShellFiles pkg-config];
+  buildInputs = [
+    lxc
+    acl
+    libcap
+    cowsql.dev
+    raft-canonical.dev
+    sqlite
+    udev.dev
+  ];
+
+  ldflags = ["-s" "-w"];
+  tags = ["libsqlite3"];
+
+  # required for go-dqlite. See: https://github.com/canonical/lxd/pull/8939
+  preBuild = ''
+    export CGO_LDFLAGS_ALLOW="(-Wl,-wrap,pthread_create)|(-Wl,-z,now)"
+  '';
+
+  # build static binaries: https://github.com/canonical/lxd/blob/6fd175c45e65cd475d198db69d6528e489733e19/Makefile#L43-L51
+  postBuild = ''
+    make incus-agent incus-migrate
+  '';
+
+  preCheck = let
+    skippedTests = [
+      "TestValidateConfig"
+      "TestConvertNetworkConfig"
+      "TestConvertStorageConfig"
+      "TestSnapshotCommon"
+      "TestContainerTestSuite"
+    ];
+  # Disable tests requiring local operations
+  in ''
+    buildFlagsArray+=("-run" "[^(${builtins.concatStringsSep "|" skippedTests})]")
+  '';
+
+  postInstall = ''
+    installShellCompletion --bash --name incus ./scripts/bash/incus
+  '';
+
+  meta = with lib; {
+    description = "A modern, secure and powerful system container and virtual machine manager.";
+    homepage = "https://linuxcontainers.org/incus/introduction/";
+    changelog = "https://github.com/lxc/incus/releases/tag/incus-${version}";
+    license = licenses.asl20;
+    maintainers = with lib.maintainers; [ imbearchild ];
+    mainProgram = "incus";
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index be0b5ee1f1c6..f7367f3de2b0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -42121,4 +42121,6 @@ with pkgs;
   code-maat = callPackage ../development/tools/code-maat {};
 
   cowsql = callPackage ../by-name/co/cowsql/package.nix { };
+
+  incus = callPackage ../by-name/in/incus/package.nix { };
 }
