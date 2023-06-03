From: "Andrew Brooks" <andrewgrantbrooks@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teamd: init at 1.31
Date: Sat, 03 Jun 2023 00:45:57 +0000
Message-ID: <235680.patch.039adb73fe94@nixpkgs.nixlore.dev>
In-Reply-To: <235680@nixpkgs.nixlore.dev>
References: <235680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235680/commits/039adb73fe9458400a8bdbee41e75bc0175c04da
X-GitHub-Login: agbrooks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/teamd/default.nix | 35 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/tools/networking/teamd/default.nix

diff --git a/pkgs/tools/networking/teamd/default.nix b/pkgs/tools/networking/teamd/default.nix
new file mode 100644
index 000000000000..037c1471b7bc
--- /dev/null
+++ b/pkgs/tools/networking/teamd/default.nix
@@ -0,0 +1,35 @@
+{
+  autoreconfHook,
+  fetchFromGitHub,
+  lib,
+  stdenv,
+
+  libdaemon,
+  libnl,
+  jansson,
+  pkg-config
+}:
+
+stdenv.mkDerivation rec {
+  pname = "teamd";
+  version = "1.31";
+  outputs = ["dev" "lib" "man" "out"];
+
+  buildInputs = [libdaemon libnl jansson];
+  nativeBuildInputs = [autoreconfHook pkg-config];
+
+  src = fetchFromGitHub {
+    owner = "jpirko";
+    repo = "libteam";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-V1l0e84G7uRPEyw6BOOsd3MJ/HqMSkJ9HckpMP7LJ7s=";
+  };
+
+  meta = with lib; {
+    description = "A library for controlling team network devices";
+    homepage = "https://libteam.org";
+    license = licenses.lgpl21;
+    maintainers = [maintainers.agbrooks];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a119d3dad7d3..c4da2897f9f3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1744,6 +1744,8 @@ with pkgs;
 
   tauon = callPackage ../applications/audio/tauon { };
 
+  teamd = callPackage ../tools/networking/teamd { };
+
   tere = callPackage ../tools/misc/tere { };
 
   termusic = callPackage ../applications/audio/termusic { };
