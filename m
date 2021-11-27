From: "Steven Pease" <peasteven@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] unxar: init at 0.1.0
Date: Sat, 27 Nov 2021 05:05:35 +0000
Message-ID: <147567.patch.59b9a1bf9511@nixpkgs.nixlore.dev>
In-Reply-To: <147567@nixpkgs.nixlore.dev>
References: <147567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147567/commits/59b9a1bf95119c1794a37d3c9d2a866fb717cc73
X-GitHub-Login: spease
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/archivers/unxar/default.nix   | 23 +++++++++++++++++++++++
 pkgs/tools/archivers/unxar/setup-hook.sh |  6 ++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 3 files changed, 31 insertions(+)
 create mode 100644 pkgs/tools/archivers/unxar/default.nix
 create mode 100644 pkgs/tools/archivers/unxar/setup-hook.sh

diff --git a/pkgs/tools/archivers/unxar/default.nix b/pkgs/tools/archivers/unxar/default.nix
new file mode 100644
index 000000000000..47f3d65d52aa
--- /dev/null
+++ b/pkgs/tools/archivers/unxar/default.nix
@@ -0,0 +1,23 @@
+{ lib, stdenvNoCC, xar }:
+
+stdenvNoCC.mkDerivation rec {
+  version = "0.1.0";
+  pname = "unxar";
+
+  buildInputs = [ xar ];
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
+    description = "Extract a xar file";
+    license = licenses.gpl3;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ spease ];
+  };
+}
diff --git a/pkgs/tools/archivers/unxar/setup-hook.sh b/pkgs/tools/archivers/unxar/setup-hook.sh
new file mode 100644
index 000000000000..175aee005474
--- /dev/null
+++ b/pkgs/tools/archivers/unxar/setup-hook.sh
@@ -0,0 +1,6 @@
+unpackCmdHooks+=(_tryUnpackXar)
+_tryUnpackXar() {
+  xar --dump-header -f "${curSrc}" | grep -q "^magic:\s\+[0-9a-z]\+\s\+(OK)$"
+  [ $? -ne 0 ] && return 1
+  xar -xf "$curSrc"
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0c186c5af42b..8f02e10d5f11 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10773,6 +10773,8 @@ with pkgs;
 
   undmg = callPackage ../tools/archivers/undmg { };
 
+  unxar = callPackage ../tools/archivers/unxar { };
+
   uptimed = callPackage ../tools/system/uptimed { };
 
   upwork = callPackage ../applications/misc/upwork { };
