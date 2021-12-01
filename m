From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] env-lscolors: init at unstable-2021-07-27
Date: Wed, 01 Dec 2021 13:03:56 +0000
Message-ID: <148145.patch.aeb85cafef67@nixpkgs.nixlore.dev>
In-Reply-To: <148145@nixpkgs.nixlore.dev>
References: <148145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148145/commits/aeb85cafef67cd1f5b1c47abaecb07eb51dfff18
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This derivation builds value of LS_COLORS environment variable that makes GNU
ls (and some other tools) to highlight different files (distinguished by
extension) with different colors. 256 color terminal is required.
---
 pkgs/tools/misc/env-lscolors/default.nix | 27 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/tools/misc/env-lscolors/default.nix

diff --git a/pkgs/tools/misc/env-lscolors/default.nix b/pkgs/tools/misc/env-lscolors/default.nix
new file mode 100644
index 000000000000..1d9ab7612ef1
--- /dev/null
+++ b/pkgs/tools/misc/env-lscolors/default.nix
@@ -0,0 +1,27 @@
+{ lib, stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation {
+  pname = "env-lscolors";
+  version = "unstable-2022-05-05"; # upstream don't do releases
+
+  src = fetchFromGitHub {
+    owner = "trapd00r";
+    repo = "LS_COLORS";
+    rev = "7271a7a8135c1e8a82584bfc9a8ebc227c5c6b2b";
+    sha256 = "0gs2qmdxvvgs5ck2j8b6i8dqc5q91m8xrvc2ajvlhcr7in0n9iw5";
+  };
+
+  installPhase = ''
+    mkdir -p $out/share/lscolors
+    cp LS_COLORS $out/share/lscolors/LS_COLORS
+    dircolors -b LS_COLORS > $out/share/lscolors/lscolors.sh
+  '';
+
+  meta = with lib; {
+    description = "Coloring configuration for GNU ls for many filetypes";
+    homepage = "https://github.com/trapd00r/LS_COLORS";
+    license = licenses.artistic2;
+    maintainers = with maintainers; [ kaction ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dc41958306ea..a52d935d1648 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3746,6 +3746,8 @@ with pkgs;
 
   envsubst = callPackage ../tools/misc/envsubst { };
 
+  env-lscolors = callPackage ../tools/misc/env-lscolors { };
+
   er-patcher = callPackage ../tools/games/er-patcher { };
 
   errcheck = callPackage ../development/tools/errcheck { };
