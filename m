From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netproc: unstable-2022-02-11 -> 0.6.6
Date: Fri, 22 Sep 2023 16:07:36 +0000
Message-ID: <256718.patch.d75c1e561204@nixpkgs.nixlore.dev>
In-Reply-To: <256718@nixpkgs.nixlore.dev>
References: <256718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256718/commits/d75c1e561204b53ed383fbc6cccb8062ec5d3133
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Migrate to by-name hierarchy
- Use the finalAttrs pattern for easier overrides
- Add meta.mainProgram
---
 pkgs/by-name/ne/netproc/package.nix       | 26 +++++++++++++++++++++++
 pkgs/tools/networking/netproc/default.nix | 25 ----------------------
 pkgs/top-level/all-packages.nix           |  2 --
 3 files changed, 26 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/by-name/ne/netproc/package.nix
 delete mode 100644 pkgs/tools/networking/netproc/default.nix

diff --git a/pkgs/by-name/ne/netproc/package.nix b/pkgs/by-name/ne/netproc/package.nix
new file mode 100644
index 000000000000..3f5bd8cbd86b
--- /dev/null
+++ b/pkgs/by-name/ne/netproc/package.nix
@@ -0,0 +1,26 @@
+{ lib, stdenv, fetchFromGitHub, ncurses }:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "netproc";
+  version = "0.6.6";
+
+  src = fetchFromGitHub {
+    owner = "berghetti";
+    repo = "netproc";
+    rev = finalAttrs.version;
+    sha256 = "sha256-OQWlFwCga33rTseLeO8rAd+pkLHbSNf3YI5OSwrdIyk=";
+  };
+
+  buildInputs = [ ncurses ];
+
+  installFlags = [ "prefix=$(out)" ];
+
+  meta = with lib; {
+    description = "Tool to monitor network traffic based on processes";
+    homepage = "https://github.com/berghetti/netproc";
+    license = licenses.gpl3;
+    mainProgram = "netproc";
+    maintainers = [ maintainers.azuwis ];
+    platforms = platforms.linux;
+  };
+})
diff --git a/pkgs/tools/networking/netproc/default.nix b/pkgs/tools/networking/netproc/default.nix
deleted file mode 100644
index 851f71fcaab9..000000000000
--- a/pkgs/tools/networking/netproc/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, ncurses }:
-
-stdenv.mkDerivation rec {
-  pname = "netproc";
-  version = "unstable-2022-02-11";
-
-  src = fetchFromGitHub {
-    owner = "berghetti";
-    repo = "netproc";
-    rev = "87a10ce31ae150847674ad87ef84ef2fd374b420";
-    sha256 = "sha256-YSKDOvqWLCrnP1qjmzMuRgjXiXZ9D4AuxXm/3xzS4gc=";
-  };
-
-  buildInputs = [ ncurses ];
-
-  installFlags = [ "prefix=$(out)" ];
-
-  meta = with lib; {
-    description = "Tool to monitor network traffic based on processes";
-    license = licenses.gpl3;
-    homepage = "https://github.com/berghetti/netproc";
-    platforms = platforms.linux;
-    maintainers = [ maintainers.azuwis ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b2c5bbe15974..0111086b9e67 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11093,8 +11093,6 @@ with pkgs;
 
   netpbm = callPackage ../tools/graphics/netpbm { };
 
-  netproc = callPackage ../tools/networking/netproc { };
-
   netrw = callPackage ../tools/networking/netrw { };
 
   netselect = callPackage ../tools/networking/netselect { };
