From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mksh: migrate to by-name
Date: Mon, 18 Sep 2023 17:34:57 +0000
Message-ID: <255936.patch.4a206883b776@nixpkgs.nixlore.dev>
In-Reply-To: <255936@nixpkgs.nixlore.dev>
References: <255936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255936/commits/4a206883b77685da5ede66bd827f2d6e22a06021
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mk/mksh/package.nix | 61 ++++++++++++++++++++++++++++++++
 pkgs/shells/mksh/default.nix     | 60 -------------------------------
 pkgs/top-level/all-packages.nix  |  2 --
 3 files changed, 61 insertions(+), 62 deletions(-)
 create mode 100644 pkgs/by-name/mk/mksh/package.nix
 delete mode 100644 pkgs/shells/mksh/default.nix

diff --git a/pkgs/by-name/mk/mksh/package.nix b/pkgs/by-name/mk/mksh/package.nix
new file mode 100644
index 000000000000..27cee1d4e226
--- /dev/null
+++ b/pkgs/by-name/mk/mksh/package.nix
@@ -0,0 +1,61 @@
+{ lib
+, stdenv
+, fetchurl
+, installShellFiles
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mksh";
+  version = "59c";
+
+  src = fetchurl {
+    urls = [
+      "http://www.mirbsd.org/MirOS/dist/mir/mksh/mksh-R${finalAttrs.version}.tgz"
+      "http://pub.allbsd.org/MirOS/dist/mir/mksh/mksh-R${finalAttrs.version}.tgz"
+    ];
+    hash = "sha256-d64WZaM38cSMYda5Yds+UhGbOOWIhNHIloSvMfh7xQY=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  dontConfigure = true;
+
+  buildPhase = ''
+    runHook preBuild
+    sh ./Build.sh -r
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -D mksh $out/bin/mksh
+    install -D dot.mkshrc $out/share/mksh/mkshrc
+    installManPage mksh.1
+    runHook postInstall
+  '';
+
+  passthru = {
+    shellPath = "/bin/mksh";
+  };
+
+  meta = {
+    homepage = "http://www.mirbsd.org/mksh.htm";
+    description = "MirBSD Korn Shell";
+    longDescription = ''
+      The MirBSD Korn Shell is a DFSG-free and OSD-compliant (and OSI
+      approved) successor to pdksh, developed as part of the MirOS
+      Project as native Bourne/POSIX/Korn shell for MirOS BSD, but
+      also to be readily available under other UNIX(R)-like operating
+      systems.
+    '';
+    license = with lib.licenses; [ miros isc unicode-dfs-2016 ];
+    maintainers = with lib.maintainers; [ AndersonTorres joachifm ];
+    platforms = lib.platforms.unix;
+  };
+})
+# TODO [ AndersonTorres ]: lksh
+# TODO [ AndersonTorres ]: a more accurate licensing info
diff --git a/pkgs/shells/mksh/default.nix b/pkgs/shells/mksh/default.nix
deleted file mode 100644
index 3e4791e2b8a3..000000000000
--- a/pkgs/shells/mksh/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, installShellFiles
-}:
-
-stdenv.mkDerivation rec {
-  pname = "mksh";
-  version = "59c";
-
-  src = fetchurl {
-    urls = [
-      "http://www.mirbsd.org/MirOS/dist/mir/mksh/${pname}-R${version}.tgz"
-      "http://pub.allbsd.org/MirOS/dist/mir/mksh/${pname}-R${version}.tgz"
-    ];
-    hash = "sha256-d64WZaM38cSMYda5Yds+UhGbOOWIhNHIloSvMfh7xQY=";
-  };
-
-  strictDeps = true;
-  nativeBuildInputs = [
-    installShellFiles
-  ];
-
-  dontConfigure = true;
-
-  buildPhase = ''
-    runHook preBuild
-    sh ./Build.sh -r
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    install -D mksh $out/bin/mksh
-    install -D dot.mkshrc $out/share/mksh/mkshrc
-    installManPage mksh.1
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    homepage = "http://www.mirbsd.org/mksh.htm";
-    description = "MirBSD Korn Shell";
-    longDescription = ''
-      The MirBSD Korn Shell is a DFSG-free and OSD-compliant (and OSI
-      approved) successor to pdksh, developed as part of the MirOS
-      Project as native Bourne/POSIX/Korn shell for MirOS BSD, but
-      also to be readily available under other UNIX(R)-like operating
-      systems.
-    '';
-    license = with licenses; [ miros isc unicode-dfs-2016 ];
-    maintainers = with maintainers; [ AndersonTorres joachifm ];
-    platforms = platforms.unix;
-  };
-
-  passthru = {
-    shellPath = "/bin/mksh";
-  };
-}
-# TODO [ AndersonTorres ]: lksh
-# TODO [ AndersonTorres ]: a more accurate licensing info
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 715fabe0ab38..cbe07564505f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15400,8 +15400,6 @@ with pkgs;
 
   liquidprompt = callPackage ../shells/liquidprompt { };
 
-  mksh = callPackage ../shells/mksh { };
-
   murex = callPackage ../shells/murex { };
 
   oh = callPackage ../shells/oh { };
