From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zxfer: init at 1.1.7
Date: Sat, 28 May 2022 00:17:09 +0000
Message-ID: <175047.patch.ad0e6c30503c@nixpkgs.nixlore.dev>
In-Reply-To: <175047@nixpkgs.nixlore.dev>
References: <175047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175047/commits/ad0e6c30503c44aac0eb5b36bd2d899435c6bb96
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #174660
---
 pkgs/tools/filesystems/zxfer/default.nix | 55 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/tools/filesystems/zxfer/default.nix

diff --git a/pkgs/tools/filesystems/zxfer/default.nix b/pkgs/tools/filesystems/zxfer/default.nix
new file mode 100644
index 000000000000..2982ae5df654
--- /dev/null
+++ b/pkgs/tools/filesystems/zxfer/default.nix
@@ -0,0 +1,55 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, installShellFiles
+, coreutils
+, gnused
+, gawk
+, gnugrep
+, openssh
+, rsync
+}:
+
+stdenv.mkDerivation rec {
+  pname = "zxfer";
+  version = "1.1.7";
+
+  src = fetchFromGitHub {
+    repo = "zxfer";
+    owner = "allanjude";
+    rev = "v${version}";
+    sha256 = "11SQJcD3GqPYBIgaycyKkc62/diVKPuuj2Or97j+NZY=";
+  };
+
+  nativeBuildInputs = [
+   installShellFiles
+  ];
+
+  buildInputs = [
+    coreutils
+    gawk
+    gnused
+    gnugrep
+    openssh
+    rsync
+  ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp zxfer $out/bin/
+
+    installManPage zxfer.8
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/allanjude/zxfer";
+    description = "Transfer ZFS filesystems, snapshots, properties, files and directories";
+    longDescription = ''
+      Transfer a source zfs filesystem, directory or files to a destination, using
+      either zfs send/receive or rsync to do the heavy lifting.
+    '';
+    license = licenses.bsd2;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ pbsds ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a7ab64e64225..feab9556cb5e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11974,6 +11974,8 @@ with pkgs;
 
   zpool-auto-expand-partitions = callPackage ../tools/filesystems/zpool-auto-expand-partitions { };
 
+  zxfer = callPackage ../tools/filesystems/zxfer { };
+
   zile = callPackage ../applications/editors/zile { };
 
   zinnia = callPackage ../tools/inputmethods/zinnia { };
