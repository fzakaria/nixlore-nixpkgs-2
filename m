From: "Alexander Nortung" <alex_nortung@live.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pegasus-frontend: init at change this later
Date: Thu, 09 Feb 2023 22:30:37 +0000
Message-ID: <215585.patch.2ed2095304b9@nixpkgs.nixlore.dev>
In-Reply-To: <215585@nixpkgs.nixlore.dev>
References: <215585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215585/commits/2ed2095304b9ca426a10a1360a45dcc691b6dfb0
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/pegasus/default.nix  | 40 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/games/pegasus/default.nix

diff --git a/pkgs/games/pegasus/default.nix b/pkgs/games/pegasus/default.nix
new file mode 100644
index 000000000000..5f7a8b148a52
--- /dev/null
+++ b/pkgs/games/pegasus/default.nix
@@ -0,0 +1,40 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, cmake
+, gnumake
+, pkg-config
+# qt
+, qtbase
+, qmake
+, wrapQtAppsHook
+, qtgamepad
+, qtmultimedia
+, qtsvg
+# optionals
+, withGit ? true
+, git
+, SDL2
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pegasus-frontend";
+  # version = "weekly_2022w30";
+  version = "02458df0e1efdf3effebb8e463dcbfce86fcee2a";
+
+  src = fetchFromGitHub {
+    owner = "mmatyas";
+    repo = "pegasus-frontend";
+    rev = version;
+    # sha256 = "sha256-7tB1lWCDY9t2SujCgJps40ha/lgJ8XB3pGhd8UDddSM=";
+    sha256 = "sha256-AZQWxLXDcNPnzdFk/FhIgfAXA2btGGRhPOHm6hUkFbA=";
+    fetchSubmodules = true;
+    deepClone = true;
+    leaveDotGit = true;
+  };
+
+  doCheck = true;
+
+  buildInputs = [ qtbase qtgamepad qtmultimedia qtsvg SDL2 ] ++ lib.optional withGit git;
+  nativeBuildInputs = [ wrapQtAppsHook pkg-config qmake ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e2ff22c0ad24..6506b8aaef84 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18256,6 +18256,8 @@ with pkgs;
 
   peg = callPackage ../development/tools/parsing/peg { };
 
+  pegasus = libsForQt5.callPackage ../games/pegasus { };
+
   pgcli = with pkgs.python3Packages; toPythonApplication pgcli;
 
   picotool = callPackage ../development/tools/picotool { };
