From: "Dag Harju" <dagharju@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] elektroid: init at 2.1
Date: Sun, 02 Oct 2022 22:56:42 +0000
Message-ID: <194130.patch.982b5ba25c7b@nixpkgs.nixlore.dev>
In-Reply-To: <194130@nixpkgs.nixlore.dev>
References: <194130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194130/commits/982b5ba25c7b32f659d731c267c226a03e2e5d65
X-GitHub-Login: dag-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix              |  6 ++
 pkgs/applications/misc/elektroid/default.nix | 60 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 3 files changed, 68 insertions(+)
 create mode 100644 pkgs/applications/misc/elektroid/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2195778492eb..c51ded7d8845 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2928,6 +2928,12 @@
       fingerprint = "D68C 8469 5C08 7E0F 733A  28D0 EEB8 D1CE 62C4 DFEA";
     }];
   };
+  dag-h = {
+    email = "dagharju@protonmail.com";
+    github = "dag-h";
+    githubId = 16627772;
+    name = "Dag Harju";
+  };
   dalance = {
     email = "dalance@gmail.com";
     github = "dalance";
diff --git a/pkgs/applications/misc/elektroid/default.nix b/pkgs/applications/misc/elektroid/default.nix
new file mode 100644
index 000000000000..f7addb7278ab
--- /dev/null
+++ b/pkgs/applications/misc/elektroid/default.nix
@@ -0,0 +1,60 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, gtk3
+, wrapGAppsHook
+, autoreconfHook
+, pkg-config
+, gettext
+, json-glib
+, automake
+, autoconf
+, libtool
+, alsa-lib
+, libpulseaudio
+, libsndfile
+, libsamplerate
+, zlib
+, libjson
+, libzip
+}:
+
+stdenv.mkDerivation rec {
+  pname = "elektroid";
+  version = "2.1";
+
+  src = fetchFromGitHub {
+    owner = "dagargo";
+    repo = pname;
+    rev = "${version}";
+    sha256 = "sha256-T7jxtmxlFe5WPC2KYDN6jDHwuVkmA6Y/h9qizZFH5rk=";
+  };
+
+  buildInputs = [
+    wrapGAppsHook
+    autoreconfHook
+    gtk3
+    pkg-config
+    gettext
+    json-glib
+    automake
+    autoconf
+    libtool
+    alsa-lib
+    libpulseaudio
+    libsndfile
+    libsamplerate
+    zlib
+    libjson
+    libzip
+  ];
+
+  meta = with lib; {
+    description = "Transfer application for Elektron devices";
+    homepage = "https://github.com/dagargo/elektroid";
+    maintainers = with maintainers; [ dag-h ];
+    license = licenses.gpl3;
+    platforms = platforms.unix;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 80f7c717a3da..794e328f66c5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -462,6 +462,8 @@ with pkgs;
 
   efficient-compression-tool = callPackage ../tools/compression/efficient-compression-tool { };
 
+  elektroid = callPackage ../applications/misc/elektroid { };
+
   evans = callPackage ../development/tools/evans { };
 
   expressvpn = callPackage ../applications/networking/expressvpn { };
