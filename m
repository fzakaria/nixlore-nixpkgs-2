From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pycdc: init at unstable-2023-01-24
Date: Sun, 12 Feb 2023 03:49:45 +0000
Message-ID: <215913.patch.6e650a9c5137@nixpkgs.nixlore.dev>
In-Reply-To: <215913@nixpkgs.nixlore.dev>
References: <215913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215913/commits/6e650a9c51377ea7b26ebedb1f5ec6d9690e7229
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/pycdc/default.nix | 23 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/tools/misc/pycdc/default.nix

diff --git a/pkgs/tools/misc/pycdc/default.nix b/pkgs/tools/misc/pycdc/default.nix
new file mode 100644
index 000000000000..eefefe5de22e
--- /dev/null
+++ b/pkgs/tools/misc/pycdc/default.nix
@@ -0,0 +1,23 @@
+{ lib, stdenv, fetchFromGitHub, cmake, python3 }:
+
+stdenv.mkDerivation rec {
+  pname = "pycdc";
+  version = "unstable-2023-01-24";
+
+  src = fetchFromGitHub {
+    owner = "zrax";
+    repo = "pycdc";
+    rev = "a6de2209fcfce7374c01e398bd0764c76aa9eb40";
+    sha256 = "sha256-4GqtDtUyJ6bFXvdy1LyilW5LGpPzKEIpb+2GzW/ek0g=";
+  };
+
+  nativeBuildInputs = [ cmake python3 ];
+
+  meta = with lib; {
+    description = "C++ python bytecode disassembler and decompiler";
+    homepage = "https://github.com/zrax/pycdcgpl";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ siraben ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6c6ac9a1a4ed..7cccb7542b49 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1537,6 +1537,8 @@ with pkgs;
 
   proycon-wayout = callPackage ../tools/wayland/proycon-wayout {};
 
+  pycdc = callPackage ../tools/misc/pycdc { };
+
   q = callPackage ../tools/networking/q {};
 
   qFlipper = libsForQt5.callPackage ../tools/misc/qflipper { };
