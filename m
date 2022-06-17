From: "Jen-Chieh Shen" <jcs090218@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] Add eask package
Date: Fri, 17 Jun 2022 18:20:25 +0000
Message-ID: <178053.patch.8b2f44447e65@nixpkgs.nixlore.dev>
In-Reply-To: <178053@nixpkgs.nixlore.dev>
References: <178053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178053/commits/8b2f44447e656ccfa4ea613e33f99bdc6d5d168a
X-GitHub-Login: jcs090218
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix         |  6 ++++
 pkgs/development/tools/eask/default.nix | 47 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 3 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/tools/eask/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3f99a0b992d5..e2f732ac9a9c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5860,6 +5860,12 @@
       fingerprint = "A506 C38D 5CC8 47D0 DF01  134A DA8B 833B 5260 4E63";
     }];
   };
+  jcs090218 = {
+    email = "jcs090218@gmail.com";
+    github = "jcs090218";
+    githubId = 8685505;
+    name = "Jen-Chieh Shen";
+  };
   jcumming = {
     email = "jack@mudshark.org";
     github = "jcumming";
diff --git a/pkgs/development/tools/eask/default.nix b/pkgs/development/tools/eask/default.nix
new file mode 100644
index 000000000000..81387694510e
--- /dev/null
+++ b/pkgs/development/tools/eask/default.nix
@@ -0,0 +1,47 @@
+{ lib, stdenv, python3, emacs, bash }:
+
+stdenv.mkDerivation rec {
+  pname = "eask";
+
+  src = fetchgit {
+    url = "https://github.com/emacs-eask/eask.git";
+    rev = "e91e3f159eeae640b6a69617e520d8c5c9d084ed";
+    sha256 = "1d24234qrnb8787m9rrdalyg5ksrqri1i5p6wx1wai8crrm7k80j";
+  };
+  strictDeps = true;
+
+  buildPhase = ''
+    runHook preBuild
+
+    emacs --batch -L . -f batch-byte-compile cask.el cask-cli.el
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    dir=$out/share/emacs/site-lisp/cask
+    install -Dm444 -t $dir     *.el *.elc
+    install -Dm555 -t $dir/bin bin/eask
+    touch $out/.no-upgrade
+    ln -s $dir/bin/eask $out/bin/eask
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Command-line tool for building and testing Emacs Lisp packages";
+    longDescription = ''
+      Eask is a command-line tool that helps you build, lint, and test Emacs
+	  Lisp packages. It creates a clean environment to sandbox your elisp code
+	  without influencing your personal configuration.
+    '';
+
+    homepage = "https://emacs-eask.github.io/";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ jcs090218 ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bc852da83045..d6b2d8aabc55 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15516,6 +15516,8 @@ with pkgs;
 
   dwz = callPackage ../development/tools/misc/dwz { };
 
+  eask = callPackage ../development/tools/eask { };
+
   easypdkprog = callPackage ../development/embedded/easypdkprog { };
 
   editorconfig-checker = callPackage ../development/tools/misc/editorconfig-checker { };
