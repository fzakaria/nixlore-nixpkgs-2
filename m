From: "bl0v3" <bl0v3@bl0v3.mailme.at.bl0v3_followed_by_dot_and_com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] switching to pkgs/by-name/ru/rutorrent/package.nix
Date: Thu, 16 Feb 2023 23:03:57 +0000
Message-ID: <216713.patch.3cd09aea9144@nixpkgs.nixlore.dev>
In-Reply-To: <216713@nixpkgs.nixlore.dev>
References: <216713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216713/commits/3cd09aea9144812a8c782975e1749f3d31ad9db3
X-GitHub-Login: bolives-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/p2p/rutorrent/default.nix      | 25 -------------------
 pkgs/by-name/ru/rutorrent/package.nix         | 25 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 25 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/applications/networking/p2p/rutorrent/default.nix
 create mode 100644 pkgs/by-name/ru/rutorrent/package.nix

diff --git a/pkgs/applications/networking/p2p/rutorrent/default.nix b/pkgs/applications/networking/p2p/rutorrent/default.nix
deleted file mode 100644
index eeff6207d915..000000000000
--- a/pkgs/applications/networking/p2p/rutorrent/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{stdenv, lib, fetchFromGitHub }:
-
-stdenv.mkDerivation rec {
-  pname = "rutorrent";
-  version = "4.2.10";
-
-  src = fetchFromGitHub {
-    owner = "Novik";
-    repo = "ruTorrent";
-    rev = "v${version}";
-    sha256 = "Hkh2fWaZpJLxUYaojR97XVQWXTRzmFkQe4xKsmY1E8M=";
-  };
-
-  installPhase = ''
-    mkdir -p $out/
-    cp -r . $out/
-  '';
-
-  meta = with lib; {
-    description = "Yet another web front-end for rTorrent";
-    homepage = "https://github.com/Novik/ruTorrent";
-    license = licenses.gpl3Plus;
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/ru/rutorrent/package.nix b/pkgs/by-name/ru/rutorrent/package.nix
new file mode 100644
index 000000000000..eeff6207d915
--- /dev/null
+++ b/pkgs/by-name/ru/rutorrent/package.nix
@@ -0,0 +1,25 @@
+{stdenv, lib, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  pname = "rutorrent";
+  version = "4.2.10";
+
+  src = fetchFromGitHub {
+    owner = "Novik";
+    repo = "ruTorrent";
+    rev = "v${version}";
+    sha256 = "Hkh2fWaZpJLxUYaojR97XVQWXTRzmFkQe4xKsmY1E8M=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/
+    cp -r . $out/
+  '';
+
+  meta = with lib; {
+    description = "Yet another web front-end for rTorrent";
+    homepage = "https://github.com/Novik/ruTorrent";
+    license = licenses.gpl3Plus;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 168ab542b061..0c0a7ef9da36 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33998,8 +33998,6 @@ with pkgs;
 
   rusty-psn-gui = rusty-psn.override { withGui = true; };
 
-  rutorrent = callPackage ../applications/networking/p2p/rutorrent {};
-
   rymcast = callPackage ../applications/audio/rymcast {
     inherit (gnome) zenity;
   };
