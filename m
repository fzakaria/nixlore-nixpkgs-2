From: "mar-jac" <marjac@meta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Revert "tmpreaper: init at 1.6.17"
Date: Sat, 11 Mar 2023 17:31:39 +0000
Message-ID: <220702.patch.c5f224e919bc@nixpkgs.nixlore.dev>
In-Reply-To: <220702@nixpkgs.nixlore.dev>
References: <220702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220702/commits/c5f224e919bcdc205c3ca4605da2b1763f3fee02
X-GitHub-Login: mar-jac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit e1fbf2b30b82f53a4a594ef1d12c09db2306436a.
---
 default.nix                           | 28 ++++++++++++++++++++++++++
 pkgs/tools/misc/tmpreaper/default.nix | 29 ---------------------------
 2 files changed, 28 insertions(+), 29 deletions(-)
 create mode 100644 default.nix
 delete mode 100644 pkgs/tools/misc/tmpreaper/default.nix

diff --git a/default.nix b/default.nix
new file mode 100644
index 000000000000..faed7e263540
--- /dev/null
+++ b/default.nix
@@ -0,0 +1,28 @@
+let requiredVersion = import ./lib/minver.nix; in
+
+if ! builtins ? nixVersion || builtins.compareVersions requiredVersion builtins.nixVersion == 1 then
+
+  abort ''
+
+    This version of Nixpkgs requires Nix >= ${requiredVersion}, please upgrade:
+
+    - If you are running NixOS, `nixos-rebuild' can be used to upgrade your system.
+
+    - Alternatively, with Nix > 2.0 `nix upgrade-nix' can be used to imperatively
+      upgrade Nix. You may use `nix-env --version' to check which version you have.
+
+    - If you installed Nix using the install script (https://nixos.org/nix/install),
+      it is safe to upgrade by running it again:
+
+          curl -L https://nixos.org/nix/install | sh
+
+    For more information, please see the NixOS release notes at
+    https://nixos.org/nixos/manual or locally at
+    ${toString ./nixos/doc/manual/release-notes}.
+
+    If you need further help, see https://nixos.org/nixos/support.html
+  ''
+
+else
+
+  import ./pkgs/top-level/impure.nix
diff --git a/pkgs/tools/misc/tmpreaper/default.nix b/pkgs/tools/misc/tmpreaper/default.nix
deleted file mode 100644
index 0bcb7766d3c6..000000000000
--- a/pkgs/tools/misc/tmpreaper/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ stdenv, fetchurl, autoconf, automake }:
-
-let
-  inherit (stdenv.lib) optional;
-  sha256-default = "1ca94d156eb68160ec9b6ed8b97d70fbee996de21437f0cf7d0c3b46709fecbc";
-in
-stdenv.mkDerivation rec {
-  pname = "tmpreaper";
-  version = "1.6.17";
-
-  buildInputs = [ autoconf automake ];
-
-  installPhase = ''
-    mkdir -p $out/sbin
-    cp tmpreaper $out/sbin
-    mkdir -p $out/share/man/man8
-    cp tmpreaper.8 $out/share/man/man8
-  '';
-
-  doCheck = false;
-
-  src = fetchurl {
-    url = "https://deb.debian.org/debian/pool/main/t/tmpreaper/tmpreaper_${version}.tar.gz";
-    sha256 = sha256-default;
-  };
-  homepage = "https://packages.debian.org/sid/tmpreaper";
-  description = "Clean up files in directories based on their age";
-  license = "GPL-2.0-only";
-}
