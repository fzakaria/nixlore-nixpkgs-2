From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nb: Add to top-level/all-packages
Date: Wed, 27 Jan 2021 21:35:49 +0000
Message-ID: <110962.patch.6a444722f916@nixpkgs.nixlore.dev>
In-Reply-To: <110962@nixpkgs.nixlore.dev>
References: <110962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110962/commits/6a444722f9169b49ad17e8afb4deb3fe79a2cda8
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/nb/default.nix | 71 ---------------------------
 pkgs/tools/misc/nb/default.nix        | 71 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 +
 3 files changed, 73 insertions(+), 71 deletions(-)
 delete mode 100644 pkgs/applications/misc/nb/default.nix
 create mode 100644 pkgs/tools/misc/nb/default.nix

diff --git a/pkgs/applications/misc/nb/default.nix b/pkgs/applications/misc/nb/default.nix
deleted file mode 100644
index b2670c8fe008..000000000000
--- a/pkgs/applications/misc/nb/default.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{ stdenv, lib, fetchFromGitHub, installShellFiles
-, bash, git
-}:
-stdenv.mkDerivation rec {
-  version = "5.7.8";
-  pname = "nb";
-
-  src = fetchFromGitHub {
-    owner = "xwmx";
-    repo = "nb";
-    rev = version;
-    sha256 = "1sw09sgskzsn3dy4ipvl52hwh5k3cwqfhjnm7rmxbzcpfk3jm3sp";
-  };
-
-  buildInputs = [ bash git ];
-  nativeBuildInputs = [ installShellFiles ];
-
-  dontBuild = true;
-
-  installPhase = ''
-    mkdir -p $out/bin/
-    mv nb $out/bin/
-    mv bin/bookmark $out/bin/
-    
-    runHook postInstall
-  '';
-
-  postInstall = ''
-    installShellCompletion etc/nb-completion.{bash,zsh}
-  '';
-
-  meta = with lib; {
-    description = "A command line note-taking, bookmarking, archiving, and knowledge base application";
-    longDescription = ''
-      `nb` creates notes in text-based formats like Markdown, Emacs Org mode,
-      and LaTeX, can work with files in any format, can import and export notes
-      to many document formats, and can create private, password-protected
-      encrypted notes and bookmarks. With `nb`, you can write notes using Vim,
-      Emacs, VS Code, Sublime Text, and any other text editor you like. `nb`
-      works in any standard Linux / Unix environment, including macOS and
-      Windows via WSL. Optional dependencies can be installed to enhance
-      functionality, but `nb` works great without them.
-
-      `nb` is also a powerful text-based CLI bookmarking system. Page
-      information is automatically downloaded, compiled, and saved into normal
-      Markdown documents made for humans, so bookmarks are easy to edit just
-      like any other note.
-
-      `nb` uses Git in the background to automatically record changes and sync
-      notebooks with remote repositories. `nb` can also be configured to sync
-      notebooks using a general purpose syncing utility like Dropbox so notes
-      can be edited in other apps on any device.
-
-      `nb` is designed to be portable, future-focused, and vendor independent,
-      providing a full-featured and intuitive experience within a highly
-      composable user-centric text interface. The entire program is a single
-      well-tested shell script that can be installed, copied, or curled almost
-      anywhere and just work, using progressive enhancement for various
-      experience improvements in more capable environments. `nb` works great
-      whether you have one notebook with just a few notes or dozens of
-      notebooks containing thousands of notes, bookmarks, and other items. `nb`
-      makes it easy to incorporate other tools, writing apps, and workflows.
-      `nb` can be used a little, a lot, once in a while, or for just a subset
-      of features. `nb` is flexible.
-    '';
-    homepage = "https://xwmx.github.io/nb/";
-    license = licenses.agpl3Plus;
-    maintainers = [ maintainers.toonn ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/tools/misc/nb/default.nix b/pkgs/tools/misc/nb/default.nix
new file mode 100644
index 000000000000..b2670c8fe008
--- /dev/null
+++ b/pkgs/tools/misc/nb/default.nix
@@ -0,0 +1,71 @@
+{ stdenv, lib, fetchFromGitHub, installShellFiles
+, bash, git
+}:
+stdenv.mkDerivation rec {
+  version = "5.7.8";
+  pname = "nb";
+
+  src = fetchFromGitHub {
+    owner = "xwmx";
+    repo = "nb";
+    rev = version;
+    sha256 = "1sw09sgskzsn3dy4ipvl52hwh5k3cwqfhjnm7rmxbzcpfk3jm3sp";
+  };
+
+  buildInputs = [ bash git ];
+  nativeBuildInputs = [ installShellFiles ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out/bin/
+    mv nb $out/bin/
+    mv bin/bookmark $out/bin/
+    
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    installShellCompletion etc/nb-completion.{bash,zsh}
+  '';
+
+  meta = with lib; {
+    description = "A command line note-taking, bookmarking, archiving, and knowledge base application";
+    longDescription = ''
+      `nb` creates notes in text-based formats like Markdown, Emacs Org mode,
+      and LaTeX, can work with files in any format, can import and export notes
+      to many document formats, and can create private, password-protected
+      encrypted notes and bookmarks. With `nb`, you can write notes using Vim,
+      Emacs, VS Code, Sublime Text, and any other text editor you like. `nb`
+      works in any standard Linux / Unix environment, including macOS and
+      Windows via WSL. Optional dependencies can be installed to enhance
+      functionality, but `nb` works great without them.
+
+      `nb` is also a powerful text-based CLI bookmarking system. Page
+      information is automatically downloaded, compiled, and saved into normal
+      Markdown documents made for humans, so bookmarks are easy to edit just
+      like any other note.
+
+      `nb` uses Git in the background to automatically record changes and sync
+      notebooks with remote repositories. `nb` can also be configured to sync
+      notebooks using a general purpose syncing utility like Dropbox so notes
+      can be edited in other apps on any device.
+
+      `nb` is designed to be portable, future-focused, and vendor independent,
+      providing a full-featured and intuitive experience within a highly
+      composable user-centric text interface. The entire program is a single
+      well-tested shell script that can be installed, copied, or curled almost
+      anywhere and just work, using progressive enhancement for various
+      experience improvements in more capable environments. `nb` works great
+      whether you have one notebook with just a few notes or dozens of
+      notebooks containing thousands of notes, bookmarks, and other items. `nb`
+      makes it easy to incorporate other tools, writing apps, and workflows.
+      `nb` can be used a little, a lot, once in a while, or for just a subset
+      of features. `nb` is flexible.
+    '';
+    homepage = "https://xwmx.github.io/nb/";
+    license = licenses.agpl3Plus;
+    maintainers = [ maintainers.toonn ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index be94c8da9a09..8de9639e6ed9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8666,6 +8666,8 @@ with pkgs;
 
   nomino = callPackage ../tools/misc/nomino { };
 
+  nb = callPackage ../tools/misc/nb { };
+
   notable = callPackage ../applications/misc/notable { };
 
   nth = with python3Packages; toPythonApplication name-that-hash;
