From: "Steven Pease" <peasteven@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] unpkg: init at 0.1.0
Date: Sat, 27 Nov 2021 05:05:36 +0000
Message-ID: <147567.patch.f574e3e2a81c@nixpkgs.nixlore.dev>
In-Reply-To: <147567@nixpkgs.nixlore.dev>
References: <147567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147567/commits/f574e3e2a81cf320d446ff298bb56508ca573f50
X-GitHub-Login: spease
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/archivers/unpkg/default.nix   | 23 +++++++++++++++++++++++
 pkgs/tools/archivers/unpkg/setup-hook.sh | 11 +++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 3 files changed, 36 insertions(+)
 create mode 100644 pkgs/tools/archivers/unpkg/default.nix
 create mode 100644 pkgs/tools/archivers/unpkg/setup-hook.sh

diff --git a/pkgs/tools/archivers/unpkg/default.nix b/pkgs/tools/archivers/unpkg/default.nix
new file mode 100644
index 000000000000..acade0339c59
--- /dev/null
+++ b/pkgs/tools/archivers/unpkg/default.nix
@@ -0,0 +1,23 @@
+{ lib, stdenvNoCC, xar }:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "unpkg";
+  version = "0.1.0";
+
+  nativeBuildInputs = [ xar ];
+  setupHook = ./setup-hook.sh;
+
+  src = ./.;
+
+  installPhase = ''
+    mkdir -p $out/bin
+    ln -s $(command -v xar) $out/bin/xar
+  '';
+
+  meta = with lib; {
+    description = "Extract a pkg file";
+    license = licenses.gpl3;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ spease ];
+  };
+}
diff --git a/pkgs/tools/archivers/unpkg/setup-hook.sh b/pkgs/tools/archivers/unpkg/setup-hook.sh
new file mode 100644
index 000000000000..37acb9c45fc1
--- /dev/null
+++ b/pkgs/tools/archivers/unpkg/setup-hook.sh
@@ -0,0 +1,11 @@
+unpackCmdHooks+=(_tryUnpackPkg)
+_tryUnpackPkg() {
+  if ! [[ "${curSrc}" =~ \.pkg$ ]]; then return 1; fi
+  xar --dump-header -f "${curSrc}" | grep -q "^magic:\s\+[0-9a-z]\+\s\+(OK)$"
+  [ $? -ne 0 ] && return 1
+  xar -tf "${curSrc}" | grep -q "/Payload$"
+  dir="$(mktemp -d)"
+  xar -xf "${curSrc}" -C "${dir}"
+  zcat ${dir}/*/Payload | cpio -idm --no-absolute-filenames
+  rm -rf --preserve-root "${dir}"
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8f02e10d5f11..3b1a1d037119 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10773,6 +10773,8 @@ with pkgs;
 
   undmg = callPackage ../tools/archivers/undmg { };
 
+  unpkg = callPackage ../tools/archivers/unpkg { };
+
   unxar = callPackage ../tools/archivers/unxar { };
 
   uptimed = callPackage ../tools/system/uptimed { };
