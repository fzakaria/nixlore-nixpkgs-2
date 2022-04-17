From: "Alex Winter" <git@alexwinter.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] dsdcc: init at 1.9.3
Date: Sun, 17 Apr 2022 16:52:07 +0000
Message-ID: <169078.patch.f880d2d9f1a4@nixpkgs.nixlore.dev>
In-Reply-To: <169078@nixpkgs.nixlore.dev>
References: <169078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169078/commits/f880d2d9f1a49d88d4d0d3211387d8de2b048827
X-GitHub-Login: lxwntr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added dsdcc dependency to sdrangel
---
 pkgs/applications/radio/sdrangel/default.nix |  2 ++
 pkgs/development/libraries/dsdcc/default.nix | 30 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 3 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/libraries/dsdcc/default.nix

diff --git a/pkgs/applications/radio/sdrangel/default.nix b/pkgs/applications/radio/sdrangel/default.nix
index 115a0625ad18..bb29efec7d24 100644
--- a/pkgs/applications/radio/sdrangel/default.nix
+++ b/pkgs/applications/radio/sdrangel/default.nix
@@ -5,6 +5,7 @@
 , cmake
 , codec2
 , dab_lib
+, dsdcc
 , faad2
 , fetchFromGitHub
 , fetchpatch
@@ -69,6 +70,7 @@ mkDerivation rec {
     cm256cc
     codec2
     dab_lib
+    dsdcc
     faad2
     ffmpeg
     fftwFloat
diff --git a/pkgs/development/libraries/dsdcc/default.nix b/pkgs/development/libraries/dsdcc/default.nix
new file mode 100644
index 000000000000..92c957c6fe23
--- /dev/null
+++ b/pkgs/development/libraries/dsdcc/default.nix
@@ -0,0 +1,30 @@
+{ lib, stdenv, fetchFromGitHub, cmake, pkg-config
+, mbelib, serialdv
+} :
+
+stdenv.mkDerivation rec {
+  pname = "dsdcc";
+  version = "1.9.3";
+
+  src = fetchFromGitHub {
+    owner = "f4exb";
+    repo = "dsdcc";
+    rev = "v${version}";
+    sha256 = "sha256-8lO2c4fkQCaVO8IM05+Rdpo6oMxoEIObBm0y08i+/0k=";
+  };
+
+  nativeBuildInputs = [ cmake pkg-config ];
+  buildInputs = [ mbelib serialdv ];
+
+  cmakeFlags = [
+    "-DUSE_MBELIB=ON"
+  ];
+
+  meta = with lib; {
+    description = "Digital Speech Decoder (DSD) rewritten as a C++ library";
+    homepage = "https://github.com/f4exb/dsdcc";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ alexwinter ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 553e7068ac8a..6026f36010c4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3369,6 +3369,8 @@ with pkgs;
 
   dpic = callPackage ../tools/graphics/dpic { };
 
+  dsdcc = callPackage ../development/libraries/dsdcc {};
+
   dstp = callPackage ../development/tools/dstp { };
 
   dsvpn = callPackage ../applications/networking/dsvpn { };
