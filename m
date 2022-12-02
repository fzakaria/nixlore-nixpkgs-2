From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/23] git-ftp: move to git-and-tools
Date: Fri, 02 Dec 2022 02:32:16 +0000
Message-ID: <204038.patch.d5fdd6944279@nixpkgs.nixlore.dev>
In-Reply-To: <204038@nixpkgs.nixlore.dev>
References: <204038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204038/commits/d5fdd6944279430c3152c796983b3ef3ed19f5de
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-and-tools/git-ftp/default.nix         | 99 +++++++++++++++++++
 pkgs/development/tools/git-ftp/default.nix    | 99 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 100 insertions(+), 100 deletions(-)
 create mode 100644 pkgs/applications/version-management/git-and-tools/git-ftp/default.nix
 delete mode 100644 pkgs/development/tools/git-ftp/default.nix

diff --git a/pkgs/applications/version-management/git-and-tools/git-ftp/default.nix b/pkgs/applications/version-management/git-and-tools/git-ftp/default.nix
new file mode 100644
index 000000000000..57b5e3c46372
--- /dev/null
+++ b/pkgs/applications/version-management/git-and-tools/git-ftp/default.nix
@@ -0,0 +1,99 @@
+{ lib
+, resholve
+, fetchFromGitHub
+, fetchpatch
+, bash
+, coreutils
+, git
+, gnugrep
+, gawk
+, curl
+, hostname
+, gnused
+, findutils
+, lftp
+, pandoc
+, man
+}:
+
+resholve.mkDerivation rec {
+  pname = "git-ftp";
+  version = "1.6.0";
+  src = fetchFromGitHub {
+    owner = "git-ftp";
+    repo = "git-ftp";
+    rev = version;
+    sha256 = "1hxkqf7jbrx24q18yxpnd3dxzh4xk6asymwkylp1x7zg6mcci87d";
+  };
+
+  dontBuild = true;
+
+  # fix bug/typo; PRed upstream @
+  # https://github.com/git-ftp/git-ftp/pull/628
+  patches = [
+    (fetchpatch {
+      name = "fix-function-invocation-typo.patch";
+      url = "https://github.com/git-ftp/git-ftp/commit/cddf7cbba80e710758f6aac0ec0d77552ea8cd75.patch";
+      sha256 = "sha256-2B0QaMJi78Bg3bA1jp41aiyql1/LCryoaDs7+xmS1HY=";
+    })
+  ];
+
+  installPhase = ''
+    make install-all prefix=$out
+  '';
+
+  nativeBuildInputs = [ pandoc man ];
+
+  solutions = {
+    git-ftp = {
+      scripts = [ "bin/git-ftp" ];
+      interpreter = "${bash}/bin/bash";
+      inputs = [
+        coreutils
+        git
+        gnugrep
+        gawk
+        curl
+        hostname
+        gnused
+        findutils
+        lftp
+      ];
+      fake = {
+        # don't resolve impure system macOS security
+        # caution: will still be fragile if PATH is bad
+        # TODO: fixable once we figure out how to handle
+        # this entire class of problem...
+        "external" = [ "security" ];
+      };
+      keep = {
+        # looks like run-time user/env/git-config controlled
+        "$GIT_PAGER" = true;
+        "$hook" = true; # presumably git hooks given context
+      };
+      execer = [
+        # TODO: rm when binlore/resholve handle git; manually
+        # checked and see no obvious subexec for now
+        "cannot:${git}/bin/git"
+        /*
+        Mild uncertainty here. There *are* commandlikes in
+        the arguments (especially wait & cd), but I think they are
+        fine as-is, because I'm reading them as:
+        1. ftp commands
+        2. running on the remote anyways
+
+        See https://github.com/git-ftp/git-ftp/blob/057f7d8e9f00ffc5a8c6ceaa4be30af2939df41a/git-ftp#L1214-L1221
+        */
+        "cannot:${lftp}/bin/lftp"
+      ];
+    };
+  };
+
+  meta = with lib; {
+    description = "Git powered FTP client written as shell script";
+    homepage = "https://git-ftp.github.io/";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ tweber ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/tools/git-ftp/default.nix b/pkgs/development/tools/git-ftp/default.nix
deleted file mode 100644
index 57b5e3c46372..000000000000
--- a/pkgs/development/tools/git-ftp/default.nix
+++ /dev/null
@@ -1,99 +0,0 @@
-{ lib
-, resholve
-, fetchFromGitHub
-, fetchpatch
-, bash
-, coreutils
-, git
-, gnugrep
-, gawk
-, curl
-, hostname
-, gnused
-, findutils
-, lftp
-, pandoc
-, man
-}:
-
-resholve.mkDerivation rec {
-  pname = "git-ftp";
-  version = "1.6.0";
-  src = fetchFromGitHub {
-    owner = "git-ftp";
-    repo = "git-ftp";
-    rev = version;
-    sha256 = "1hxkqf7jbrx24q18yxpnd3dxzh4xk6asymwkylp1x7zg6mcci87d";
-  };
-
-  dontBuild = true;
-
-  # fix bug/typo; PRed upstream @
-  # https://github.com/git-ftp/git-ftp/pull/628
-  patches = [
-    (fetchpatch {
-      name = "fix-function-invocation-typo.patch";
-      url = "https://github.com/git-ftp/git-ftp/commit/cddf7cbba80e710758f6aac0ec0d77552ea8cd75.patch";
-      sha256 = "sha256-2B0QaMJi78Bg3bA1jp41aiyql1/LCryoaDs7+xmS1HY=";
-    })
-  ];
-
-  installPhase = ''
-    make install-all prefix=$out
-  '';
-
-  nativeBuildInputs = [ pandoc man ];
-
-  solutions = {
-    git-ftp = {
-      scripts = [ "bin/git-ftp" ];
-      interpreter = "${bash}/bin/bash";
-      inputs = [
-        coreutils
-        git
-        gnugrep
-        gawk
-        curl
-        hostname
-        gnused
-        findutils
-        lftp
-      ];
-      fake = {
-        # don't resolve impure system macOS security
-        # caution: will still be fragile if PATH is bad
-        # TODO: fixable once we figure out how to handle
-        # this entire class of problem...
-        "external" = [ "security" ];
-      };
-      keep = {
-        # looks like run-time user/env/git-config controlled
-        "$GIT_PAGER" = true;
-        "$hook" = true; # presumably git hooks given context
-      };
-      execer = [
-        # TODO: rm when binlore/resholve handle git; manually
-        # checked and see no obvious subexec for now
-        "cannot:${git}/bin/git"
-        /*
-        Mild uncertainty here. There *are* commandlikes in
-        the arguments (especially wait & cd), but I think they are
-        fine as-is, because I'm reading them as:
-        1. ftp commands
-        2. running on the remote anyways
-
-        See https://github.com/git-ftp/git-ftp/blob/057f7d8e9f00ffc5a8c6ceaa4be30af2939df41a/git-ftp#L1214-L1221
-        */
-        "cannot:${lftp}/bin/lftp"
-      ];
-    };
-  };
-
-  meta = with lib; {
-    description = "Git powered FTP client written as shell script";
-    homepage = "https://git-ftp.github.io/";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ tweber ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac6cde79b59d..2e45719378a7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1700,7 +1700,7 @@ with pkgs;
 
   git-fire = callPackage ../applications/version-management/git-and-tools/git-fire { };
 
-  git-ftp = callPackage ../development/tools/git-ftp { };
+  git-ftp = callPackage ../applications/version-management/git-and-tools/git-ftp { };
 
   git-gone = callPackage ../applications/version-management/git-and-tools/git-gone {
     inherit (darwin.apple_sdk.frameworks) Security;
