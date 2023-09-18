From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rc: migrate to by-name
Date: Mon, 18 Sep 2023 17:34:58 +0000
Message-ID: <255936.patch.c47380d2bac6@nixpkgs.nixlore.dev>
In-Reply-To: <255936@nixpkgs.nixlore.dev>
References: <255936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255936/commits/c47380d2bac6bffa43781d0d0274be5885995673
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rc/rc/package.nix  | 95 +++++++++++++++++++++++++++++++++
 pkgs/shells/rc/default.nix      | 95 ---------------------------------
 pkgs/top-level/all-packages.nix |  2 -
 3 files changed, 95 insertions(+), 97 deletions(-)
 create mode 100644 pkgs/by-name/rc/rc/package.nix
 delete mode 100644 pkgs/shells/rc/default.nix

diff --git a/pkgs/by-name/rc/rc/package.nix b/pkgs/by-name/rc/rc/package.nix
new file mode 100644
index 000000000000..1e1e968e7333
--- /dev/null
+++ b/pkgs/by-name/rc/rc/package.nix
@@ -0,0 +1,95 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, pkgsStatic
+, byacc
+, ed
+, ncurses
+, readline
+, installShellFiles
+, historySupport ? true
+, readlineSupport ? true
+, lineEditingLibrary ? if (stdenv.hostPlatform.isDarwin
+                           || stdenv.hostPlatform.isStatic)
+                       then "null"
+                       else "readline"
+}:
+
+assert lib.elem lineEditingLibrary [ "null" "edit" "editline" "readline" "vrl" ];
+assert !(lib.elem lineEditingLibrary [ "edit" "editline" "vrl" ]); # broken
+assert (lineEditingLibrary == "readline") -> readlineSupport;
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rc";
+  version = "unstable-2023-06-14";
+
+  src = fetchFromGitHub {
+    owner = "rakitzis";
+    repo = "rc";
+    rev = "4aaba1a9cb9fdbb8660696a87850836ffdb09599";
+    hash = "sha256-Yql3mt7hTO2W7wTfPje+X2zBGTHiNXGGXYORJewJIM8=";
+  };
+
+  outputs = [ "out" "man" ];
+
+  # TODO: think on a less ugly fixup
+  postPatch = ''
+    ed -v -s Makefile << EOS
+    # - remove reference to now-inexistent git index file
+    /version.h:/ s| .git/index||
+    # - manually insert the git revision string
+    /v=/ c
+    ${"\t"}v=${builtins.substring 0 7 finalAttrs.src.rev}
+    .
+    /\.git\/index:/ d
+    w
+    q
+    EOS
+  '';
+
+  nativeBuildInputs = [
+    byacc
+    ed
+    installShellFiles
+  ];
+
+  buildInputs = [
+    ncurses
+  ]
+  ++ lib.optionals readlineSupport [
+    readline
+  ];
+
+  strictDeps = true;
+
+  makeFlags  = [
+    "CC=${stdenv.cc.targetPrefix}cc"
+    "PREFIX=${placeholder "out"}"
+    "MANPREFIX=${placeholder "man"}/share/man"
+    "CPPFLAGS=\"-DSIGCLD=SIGCHLD\""
+    "EDIT=${lineEditingLibrary}"
+  ];
+
+  buildFlags = [
+    "all"
+  ] ++ lib.optionals historySupport [
+    "history"
+  ];
+
+  postInstall = lib.optionalString historySupport ''
+    installManPage history.1
+  '';
+
+  passthru = {
+    shellPath = "/bin/rc";
+    tests.static = pkgsStatic.rc;
+  };
+
+  meta = {
+    homepage = "https://github.com/rakitzis/rc";
+    description = "The Plan 9 shell";
+    license = [ lib.licenses.zlib ];
+    mainProgram = "rc";
+    maintainers = with lib.maintainers; [ ramkromberg AndersonTorres ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/shells/rc/default.nix b/pkgs/shells/rc/default.nix
deleted file mode 100644
index 1e1e968e7333..000000000000
--- a/pkgs/shells/rc/default.nix
+++ /dev/null
@@ -1,95 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, pkgsStatic
-, byacc
-, ed
-, ncurses
-, readline
-, installShellFiles
-, historySupport ? true
-, readlineSupport ? true
-, lineEditingLibrary ? if (stdenv.hostPlatform.isDarwin
-                           || stdenv.hostPlatform.isStatic)
-                       then "null"
-                       else "readline"
-}:
-
-assert lib.elem lineEditingLibrary [ "null" "edit" "editline" "readline" "vrl" ];
-assert !(lib.elem lineEditingLibrary [ "edit" "editline" "vrl" ]); # broken
-assert (lineEditingLibrary == "readline") -> readlineSupport;
-stdenv.mkDerivation (finalAttrs: {
-  pname = "rc";
-  version = "unstable-2023-06-14";
-
-  src = fetchFromGitHub {
-    owner = "rakitzis";
-    repo = "rc";
-    rev = "4aaba1a9cb9fdbb8660696a87850836ffdb09599";
-    hash = "sha256-Yql3mt7hTO2W7wTfPje+X2zBGTHiNXGGXYORJewJIM8=";
-  };
-
-  outputs = [ "out" "man" ];
-
-  # TODO: think on a less ugly fixup
-  postPatch = ''
-    ed -v -s Makefile << EOS
-    # - remove reference to now-inexistent git index file
-    /version.h:/ s| .git/index||
-    # - manually insert the git revision string
-    /v=/ c
-    ${"\t"}v=${builtins.substring 0 7 finalAttrs.src.rev}
-    .
-    /\.git\/index:/ d
-    w
-    q
-    EOS
-  '';
-
-  nativeBuildInputs = [
-    byacc
-    ed
-    installShellFiles
-  ];
-
-  buildInputs = [
-    ncurses
-  ]
-  ++ lib.optionals readlineSupport [
-    readline
-  ];
-
-  strictDeps = true;
-
-  makeFlags  = [
-    "CC=${stdenv.cc.targetPrefix}cc"
-    "PREFIX=${placeholder "out"}"
-    "MANPREFIX=${placeholder "man"}/share/man"
-    "CPPFLAGS=\"-DSIGCLD=SIGCHLD\""
-    "EDIT=${lineEditingLibrary}"
-  ];
-
-  buildFlags = [
-    "all"
-  ] ++ lib.optionals historySupport [
-    "history"
-  ];
-
-  postInstall = lib.optionalString historySupport ''
-    installManPage history.1
-  '';
-
-  passthru = {
-    shellPath = "/bin/rc";
-    tests.static = pkgsStatic.rc;
-  };
-
-  meta = {
-    homepage = "https://github.com/rakitzis/rc";
-    description = "The Plan 9 shell";
-    license = [ lib.licenses.zlib ];
-    mainProgram = "rc";
-    maintainers = with lib.maintainers; [ ramkromberg AndersonTorres ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cbe07564505f..c38f608c822f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12561,8 +12561,6 @@ with pkgs;
 
   ratt = callPackage ../applications/misc/ratt { };
 
-  rc = callPackage ../shells/rc { };
-
   rc-9front = callPackage ../shells/rc-9front { };
 
   rcon = callPackage ../tools/networking/rcon { };
