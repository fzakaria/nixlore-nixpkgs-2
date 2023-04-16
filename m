From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] serial-studio: init at 1.1.7
Date: Sun, 16 Apr 2023 19:21:28 +0000
Message-ID: <226515.patch.2e30ea3fac44@nixpkgs.nixlore.dev>
In-Reply-To: <226515@nixpkgs.nixlore.dev>
References: <226515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226515/commits/2e30ea3fac4425e9354c3a273395857976394499
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/serial-studio/default.nix            | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/applications/misc/serial-studio/default.nix

diff --git a/pkgs/applications/misc/serial-studio/default.nix b/pkgs/applications/misc/serial-studio/default.nix
new file mode 100644
index 000000000000..1e205618f400
--- /dev/null
+++ b/pkgs/applications/misc/serial-studio/default.nix
@@ -0,0 +1,26 @@
+{ lib, stdenv, fetchFromGitHub, qmake, qtquickcontrols2, qtserialport, qtsvg, wrapQtAppsHook }:
+
+stdenv.mkDerivation rec {
+  pname = "serial-studio";
+  version = "1.1.7";
+
+  src = fetchFromGitHub {
+    owner = "Serial-Studio";
+    repo = "Serial-Studio";
+    rev = "v${version}";
+    hash = "sha256-Tsd1PGB7cO8h3HDifOtB8jsnj+fS4a/o5nfLoohVLM4=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ qmake wrapQtAppsHook ];
+
+  buildInputs = [ qtquickcontrols2 qtserialport qtsvg ];
+
+  meta = with lib; {
+    description = "Multi-purpose serial data visualization & processing program";
+    homepage = "https://serial-studio.github.io/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ sikmir ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 43d13b2a3d6f..b11efe4541ea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39760,6 +39760,8 @@ with pkgs;
 
   sequelpro = callPackage ../applications/misc/sequelpro { };
 
+  serial-studio = libsForQt5.callPackage ../applications/misc/serial-studio { };
+
   snowsql = callPackage ../applications/misc/snowsql { };
 
   snowmachine = python3Packages.callPackage ../applications/misc/snowmachine { };
