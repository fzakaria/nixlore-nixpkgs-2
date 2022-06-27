From: "Kevin Griffin" <me@kevin.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmcp: move to X11 directory
Date: Mon, 27 Jun 2022 02:45:17 +0000
Message-ID: <179276.patch.aae047672851@nixpkgs.nixlore.dev>
In-Reply-To: <179276@nixpkgs.nixlore.dev>
References: <179276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179276/commits/aae0476728516c6a2ce78638fbc13436c4f4fa19
X-GitHub-Login: kevingriffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lowercase x11 directory was causing errors
on macOS machines.
---
 pkgs/tools/X11/xmcp/default.nix | 33 +++++++++++++++++++++++++++++++++
 pkgs/tools/x11/xmcp/default.nix | 33 ---------------------------------
 pkgs/top-level/all-packages.nix |  2 +-
 3 files changed, 34 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/tools/X11/xmcp/default.nix
 delete mode 100644 pkgs/tools/x11/xmcp/default.nix

diff --git a/pkgs/tools/X11/xmcp/default.nix b/pkgs/tools/X11/xmcp/default.nix
new file mode 100644
index 000000000000..178861d63724
--- /dev/null
+++ b/pkgs/tools/X11/xmcp/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, libX11
+}:
+
+stdenv.mkDerivation rec {
+  pname = "xmcp";
+  version = "unstable-2020-10-10";
+
+  src = fetchFromGitHub {
+    owner = "blblapco";
+    repo = "xmcp";
+    rev = "ee56225f1665f9edc04fe5c165809f2fe160a420";
+    sha256 = "sha256-B3YkYrVEg6UJ2ApaVook4N2XvrCboxDMUG5CN9I79Sg=";
+  };
+
+  buildInputs = [ libX11 ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm0755 xmcp $out/bin/xmcp
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Tiny color picker for X11";
+    homepage = "https://github.com/blblapco/xmcp";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ azahi ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/tools/x11/xmcp/default.nix b/pkgs/tools/x11/xmcp/default.nix
deleted file mode 100644
index 178861d63724..000000000000
--- a/pkgs/tools/x11/xmcp/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, libX11
-}:
-
-stdenv.mkDerivation rec {
-  pname = "xmcp";
-  version = "unstable-2020-10-10";
-
-  src = fetchFromGitHub {
-    owner = "blblapco";
-    repo = "xmcp";
-    rev = "ee56225f1665f9edc04fe5c165809f2fe160a420";
-    sha256 = "sha256-B3YkYrVEg6UJ2ApaVook4N2XvrCboxDMUG5CN9I79Sg=";
-  };
-
-  buildInputs = [ libX11 ];
-
-  installPhase = ''
-    runHook preInstall
-    install -Dm0755 xmcp $out/bin/xmcp
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Tiny color picker for X11";
-    homepage = "https://github.com/blblapco/xmcp";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ azahi ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 233ae5c9a2bd..e9bb998b036a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35687,7 +35687,7 @@ with pkgs;
 
   xsos = callPackage ../os-specific/linux/xsos { };
 
-  xmcp = callPackage ../tools/x11/xmcp { };
+  xmcp = callPackage ../tools/X11/xmcp { };
 
   zk = callPackage ../applications/office/zk {};
 
