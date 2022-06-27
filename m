From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/24] nimmm: move to applications/file-managers
Date: Mon, 27 Jun 2022 03:17:57 +0000
Message-ID: <179279.patch.2e6338d62e8b@nixpkgs.nixlore.dev>
In-Reply-To: <179279@nixpkgs.nixlore.dev>
References: <179279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179279/commits/2e6338d62e8bdeeb7cf0001b1ecd704505a3fc8a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../file-managers/nimmm/default.nix           | 25 +++++++++++++++++++
 .../terminal-emulators/nimmm/default.nix      | 25 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 26 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/applications/file-managers/nimmm/default.nix
 delete mode 100644 pkgs/applications/terminal-emulators/nimmm/default.nix

diff --git a/pkgs/applications/file-managers/nimmm/default.nix b/pkgs/applications/file-managers/nimmm/default.nix
new file mode 100644
index 000000000000..0e0d75ab8012
--- /dev/null
+++ b/pkgs/applications/file-managers/nimmm/default.nix
@@ -0,0 +1,25 @@
+{ lib, nimPackages, fetchFromGitHub, nim, termbox, pcre }:
+
+nimPackages.buildNimPackage rec {
+  pname = "nimmm";
+  version = "0.2.0";
+  nimBinOnly = true;
+
+  src = fetchFromGitHub {
+    owner = "joachimschmidt557";
+    repo = "nimmm";
+    rev = "v${version}";
+    sha256 = "168n61avphbxsxfq8qzcnlqx6wgvz5yrjvs14g25cg3k46hj4xqg";
+  };
+
+  buildInputs = [ termbox pcre ]
+    ++ (with nimPackages; [ noise nimbox lscolors ]);
+
+  meta = with lib; {
+    description = "Terminal file manager written in nim";
+    homepage = "https://github.com/joachimschmidt557/nimmm";
+    license = licenses.gpl3;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.joachimschmidt557 ];
+  };
+}
diff --git a/pkgs/applications/terminal-emulators/nimmm/default.nix b/pkgs/applications/terminal-emulators/nimmm/default.nix
deleted file mode 100644
index 0e0d75ab8012..000000000000
--- a/pkgs/applications/terminal-emulators/nimmm/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib, nimPackages, fetchFromGitHub, nim, termbox, pcre }:
-
-nimPackages.buildNimPackage rec {
-  pname = "nimmm";
-  version = "0.2.0";
-  nimBinOnly = true;
-
-  src = fetchFromGitHub {
-    owner = "joachimschmidt557";
-    repo = "nimmm";
-    rev = "v${version}";
-    sha256 = "168n61avphbxsxfq8qzcnlqx6wgvz5yrjvs14g25cg3k46hj4xqg";
-  };
-
-  buildInputs = [ termbox pcre ]
-    ++ (with nimPackages; [ noise nimbox lscolors ]);
-
-  meta = with lib; {
-    description = "Terminal file manager written in nim";
-    homepage = "https://github.com/joachimschmidt557/nimmm";
-    license = licenses.gpl3;
-    platforms = platforms.unix;
-    maintainers = [ maintainers.joachimschmidt557 ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 05e70228c740..8b0d208977d4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1620,7 +1620,7 @@ with pkgs;
 
   mrxvt = callPackage ../applications/terminal-emulators/mrxvt { };
 
-  nimmm = callPackage ../applications/terminal-emulators/nimmm { };
+  nimmm = callPackage ../applications/file-managers/nimmm { };
 
   roxterm = callPackage ../applications/terminal-emulators/roxterm { };
 
