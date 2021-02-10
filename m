From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] mpd_clientlib: rename to libmpdclient
Date: Wed, 10 Feb 2021 15:29:20 +0000
Message-ID: <112662.patch.8eb03e275829@nixpkgs.nixlore.dev>
In-Reply-To: <112662@nixpkgs.nixlore.dev>
References: <112662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112662/commits/8eb03e27582935aa1c6e8b0c09194637dc90bdb8
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The name libmpdclient is the original name of the project, and it is the most
used by other projects and package managers. Also, there is no reason why not to
use the name libmpdclient.
---
 pkgs/servers/mpd/clientlib.nix    | 24 ------------------------
 pkgs/servers/mpd/libmpdclient.nix | 30 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  3 ++-
 3 files changed, 32 insertions(+), 25 deletions(-)
 delete mode 100644 pkgs/servers/mpd/clientlib.nix
 create mode 100644 pkgs/servers/mpd/libmpdclient.nix

diff --git a/pkgs/servers/mpd/clientlib.nix b/pkgs/servers/mpd/clientlib.nix
deleted file mode 100644
index e0df9458f878..000000000000
--- a/pkgs/servers/mpd/clientlib.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, meson, ninja, fixDarwinDylibNames }:
-
-stdenv.mkDerivation rec {
-  version = "2.19";
-  pname = "libmpdclient";
-
-  src = fetchFromGitHub {
-    owner  = "MusicPlayerDaemon";
-    repo   = "libmpdclient";
-    rev    = "v${version}";
-    sha256 = "01agvjscdxagw6jcfx0wg81c4b6p8rh0hp3slycmjs2b835kvmq2";
-  };
-
-  nativeBuildInputs = [ meson ninja ]
-  ++ lib.optional stdenv.isDarwin fixDarwinDylibNames;
-
-  meta = with lib; {
-    description = "Client library for MPD (music player daemon)";
-    homepage = "https://www.musicpd.org/libs/libmpdclient/";
-    license = licenses.gpl2;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ ehmry ];
-  };
-}
diff --git a/pkgs/servers/mpd/libmpdclient.nix b/pkgs/servers/mpd/libmpdclient.nix
new file mode 100644
index 000000000000..4ff45b527b14
--- /dev/null
+++ b/pkgs/servers/mpd/libmpdclient.nix
@@ -0,0 +1,30 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, meson
+, ninja
+, fixDarwinDylibNames
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libmpdclient";
+  version = "2.19";
+
+  src = fetchFromGitHub {
+    owner  = "MusicPlayerDaemon";
+    repo   = pname;
+    rev    = "v${version}";
+    sha256 = "01agvjscdxagw6jcfx0wg81c4b6p8rh0hp3slycmjs2b835kvmq2";
+  };
+
+  nativeBuildInputs = [ meson ninja ]
+  ++ lib.optional stdenv.isDarwin fixDarwinDylibNames;
+
+  meta = with lib; {
+    description = "Client library for MPD (music player daemon)";
+    homepage = "https://www.musicpd.org/libs/libmpdclient/";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ ehmry AndersonTorres ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a4656d30db62..ccd532c2e674 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17916,7 +17916,8 @@ in
   inherit (callPackages ../servers/mpd { })
     mpd mpd-small mpdWithFeatures;
 
-  mpd_clientlib = callPackage ../servers/mpd/clientlib.nix { };
+  mpd_clientlib = libmpdclient;
+  libmpdclient = callPackage ../servers/mpd/libmpdclient.nix { };
 
   mpdscribble = callPackage ../tools/misc/mpdscribble { };
 
