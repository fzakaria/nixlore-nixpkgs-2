From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] tillitis-qemu: init at 7.2.1
Date: Fri, 21 Apr 2023 07:30:01 +0000
Message-ID: <227404.patch.4ffb01204002@nixpkgs.nixlore.dev>
In-Reply-To: <227404@nixpkgs.nixlore.dev>
References: <227404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227404/commits/4ffb012040025541c53028caafe497ca836e1acd
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tillitis/qemu.nix     | 49 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  1 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/misc/tillitis/qemu.nix

diff --git a/pkgs/misc/tillitis/qemu.nix b/pkgs/misc/tillitis/qemu.nix
new file mode 100644
index 000000000000..4425c945ab4e
--- /dev/null
+++ b/pkgs/misc/tillitis/qemu.nix
@@ -0,0 +1,49 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchpatch
+, qemu
+, git
+, buildPackages
+}:
+
+(qemu.override { enableDocs = false; })
+  .overrideAttrs(previousAttrs: {
+  version = "7.2.1";
+
+  # This is just `git rebase` of the tillitis fork forward to
+  # upstream v7.2.1, with a few very small and very obvious merge
+  # conflicts fixed.
+  #
+  # An official rebase from tillits has been requested:
+  # https://github.com/tillitis/qemu/issues/13
+  #
+  src = fetchFromGitHub {
+    owner = "amjoseph-nixpkgs";
+    repo = "qemu";
+    rev = "e17b37e28046c7ca089db90dd3fa168cc0c02fce";
+    hash = "sha256-hQcEHU9dS5Z0z9YjUJdXJfkm42U3SXF4n0DcEleIeac=";
+    fetchSubmodules = true;
+  };
+
+  naiveBuildInputs = previousAttrs.nativeBuildInputs ++ [
+    git
+  ];
+
+  configureFlags = previousAttrs.configureFlags ++ [
+    "--with-git=${buildPackages.git}/bin/git"
+
+    # https://github.com/tillitis/tillitis-key1-apps#running-device-apps-in-qemu
+    "--target-list=riscv32-softmmu"
+
+    # https://github.com/tillitis/qemu/issues/3
+    "--disable-werror"
+  ];
+
+  NIX_CFLAGS_COMPILE = (previousAttrs.NIX_CFLAGS_COMPILE or "") + "-Wno-error=discarded-qualifiers";
+
+  meta = previousAttrs.meta // {
+    description = previousAttrs.meta.description + "(tillitis fork)";
+    homepage = "https://github.com/tillitis/qemu/";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 555dc7427448..b3268d227ba6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39752,6 +39752,7 @@ with pkgs;
 
   tillitis-firmware-softcpu = callPackage ../misc/tillitis/firmware-softcpu.nix { };
   tillitis-gateware = callPackage ../misc/tillitis/gateware.nix { };
+  tillitis-qemu = callPackage ../misc/tillitis/qemu.nix { };
 
   duti = callPackage ../os-specific/darwin/duti {
     inherit (darwin.apple_sdk.frameworks) ApplicationServices;
