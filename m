From: "Antonio Yang" <yanganto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-folder2channel: init
Date: Sat, 24 Oct 2020 02:28:38 +0000
Message-ID: <101524.patch.295828b469cb@nixpkgs.nixlore.dev>
In-Reply-To: <101524@nixpkgs.nixlore.dev>
References: <101524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101524/commits/295828b469cb43159424d57d2fab91ccba2db7a7
X-GitHub-Login: yanganto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add nix-folder2channel script to make the nixpkgs into a channel in developing nix packages.
---
 .../nix-folder2channel/default.nix            | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/tools/package-management/nix-folder2channel/default.nix

diff --git a/pkgs/tools/package-management/nix-folder2channel/default.nix b/pkgs/tools/package-management/nix-folder2channel/default.nix
new file mode 100644
index 000000000000..f490a68f73ad
--- /dev/null
+++ b/pkgs/tools/package-management/nix-folder2channel/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, writeScriptBin, buildEnv, git, busybox }:
+let
+  nix-folder2channel-script = writeScriptBin "nix-folder2channel" ''
+    #!${stdenv.shell}
+    if ! [ -f flake.nix ]; then
+      echo Please run at root of nixpkgs
+      exit 1
+    fi
+
+    HASH=$(nix-build nixos/release.nix -A channel --arg nixpkgs  '{ outPath = ./. ; revCount = "'$(${git}/bin/git rev-list HEAD | ${busybox}/bin/wc -l)'"; shortRev = "'$(${git}/bin/git rev-parse --short HEAD)'"; }' | ${busybox}/bin/awk -F'/' '{print $4}')
+    TARBAL_NAME=`echo $HASH | ${busybox}/bin/sed -e 's/.*-//'`
+
+    nix-channel --remove nixos
+    nix-channel --add file:///nix/store/$HASH/tarballs/nixos-$TARBAL_NAME.tar.xz nixos
+    nix-channel --update
+
+    echo "nix-channel change to current folder"
+    nix-channel --list
+  '';
+
+in {
+  nix-folder2channel = buildEnv {
+    name = "nix-folder2channel";
+    paths = [ nix-folder2channel-script ];
+    meta = with stdenv.lib; {
+      description = "Help developers set nixos channel from source code";
+      maintainers = with maintainers; [ yanganto SuperSandro2000 ];
+      platforms = platforms.unix;
+    };
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fd731dd97561..27a53c999333 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2298,6 +2298,8 @@ in
 
   nix-direnv = callPackage ../tools/misc/nix-direnv { };
 
+  nix-folder2channel = callPackage ../tools/package-management/nix-folder2channel { };
+
   nix-output-monitor = haskell.lib.justStaticExecutables (haskellPackages.nix-output-monitor);
 
   nix-template = callPackage ../tools/package-management/nix-template { };
