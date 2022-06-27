From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/24] noice: move to applications/file-managers
Date: Mon, 27 Jun 2022 03:18:03 +0000
Message-ID: <179279.patch.77f472a4cf6e@nixpkgs.nixlore.dev>
In-Reply-To: <179279@nixpkgs.nixlore.dev>
References: <179279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179279/commits/77f472a4cf6edee31175f6afe110a10b69a5b9d6
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../file-managers/noice/default.nix           | 37 +++++++++++++++++++
 pkgs/applications/misc/noice/default.nix      | 37 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 38 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/applications/file-managers/noice/default.nix
 delete mode 100644 pkgs/applications/misc/noice/default.nix

diff --git a/pkgs/applications/file-managers/noice/default.nix b/pkgs/applications/file-managers/noice/default.nix
new file mode 100644
index 000000000000..e67346c51715
--- /dev/null
+++ b/pkgs/applications/file-managers/noice/default.nix
@@ -0,0 +1,37 @@
+{ lib, stdenv, fetchgit, ncurses, conf ? null }:
+
+with lib;
+
+stdenv.mkDerivation rec {
+  pname = "noice";
+  version = "0.8";
+
+  src = fetchgit {
+    url = "git://git.2f30.org/noice.git";
+    rev = "refs/tags/v${version}";
+    sha256 = "0975j4m93s9a21pazwdzn4gqhkngwq7q6ghp0q8a75r6c4fb7aar";
+  };
+
+  postPatch = ''
+    # Add support for ncurses-6.3. Can be dropped with 0.9 release.
+    # Fixed upstream at: https://git.2f30.org/noice/commit/53c35e6b340b7c135038e00057a198f03cb7d7cf.html
+    substituteInPlace noice.c --replace 'printw(str);' 'printw("%s", str);'
+  '';
+
+  configFile = optionalString (conf!=null) (builtins.toFile "config.def.h" conf);
+  preBuild = optionalString (conf!=null) "cp ${configFile} config.def.h";
+
+  buildInputs = [ ncurses ];
+
+  buildFlags = [ "LDLIBS=-lncurses" ];
+
+  installFlags = [ "DESTDIR=$(out)" "PREFIX=" ];
+
+  meta = {
+    description = "Small ncurses-based file browser";
+    homepage = "https://git.2f30.org/noice/";
+    license = licenses.bsd2;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ jfrankenau ];
+  };
+}
diff --git a/pkgs/applications/misc/noice/default.nix b/pkgs/applications/misc/noice/default.nix
deleted file mode 100644
index e67346c51715..000000000000
--- a/pkgs/applications/misc/noice/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ lib, stdenv, fetchgit, ncurses, conf ? null }:
-
-with lib;
-
-stdenv.mkDerivation rec {
-  pname = "noice";
-  version = "0.8";
-
-  src = fetchgit {
-    url = "git://git.2f30.org/noice.git";
-    rev = "refs/tags/v${version}";
-    sha256 = "0975j4m93s9a21pazwdzn4gqhkngwq7q6ghp0q8a75r6c4fb7aar";
-  };
-
-  postPatch = ''
-    # Add support for ncurses-6.3. Can be dropped with 0.9 release.
-    # Fixed upstream at: https://git.2f30.org/noice/commit/53c35e6b340b7c135038e00057a198f03cb7d7cf.html
-    substituteInPlace noice.c --replace 'printw(str);' 'printw("%s", str);'
-  '';
-
-  configFile = optionalString (conf!=null) (builtins.toFile "config.def.h" conf);
-  preBuild = optionalString (conf!=null) "cp ${configFile} config.def.h";
-
-  buildInputs = [ ncurses ];
-
-  buildFlags = [ "LDLIBS=-lncurses" ];
-
-  installFlags = [ "DESTDIR=$(out)" "PREFIX=" ];
-
-  meta = {
-    description = "Small ncurses-based file browser";
-    homepage = "https://git.2f30.org/noice/";
-    license = licenses.bsd2;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ jfrankenau ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d05f62a1de60..9c2053ec1cc0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8774,7 +8774,7 @@ with pkgs;
 
   nitter = callPackage ../servers/nitter { };
 
-  noice = callPackage ../applications/misc/noice { };
+  noice = callPackage ../applications/file-managers/noice { };
 
   noip = callPackage ../tools/networking/noip { };
 
