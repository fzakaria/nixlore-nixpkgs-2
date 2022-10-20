From: "Jay Bosamiya" <jaybosamiya@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] graudit: init at 3.4
Date: Thu, 20 Oct 2022 01:43:59 +0000
Message-ID: <196853.patch.0f5b4e4fe986@nixpkgs.nixlore.dev>
In-Reply-To: <196853@nixpkgs.nixlore.dev>
References: <196853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196853/commits/0f5b4e4fe9861c695cc9e5ca731e95978bf0246e
X-GitHub-Login: jaybosamiya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/analysis/graudit/default.nix        | 43 +++++++++++++++++++
 .../tools/analysis/graudit/fix-lib-path.patch | 23 ++++++++++
 .../graudit/remove-fixed-prefix.patch         | 12 ++++++
 .../analysis/graudit/remove-git-test.patch    | 11 +++++
 pkgs/top-level/all-packages.nix               |  2 +
 5 files changed, 91 insertions(+)
 create mode 100644 pkgs/development/tools/analysis/graudit/default.nix
 create mode 100644 pkgs/development/tools/analysis/graudit/fix-lib-path.patch
 create mode 100644 pkgs/development/tools/analysis/graudit/remove-fixed-prefix.patch
 create mode 100644 pkgs/development/tools/analysis/graudit/remove-git-test.patch

diff --git a/pkgs/development/tools/analysis/graudit/default.nix b/pkgs/development/tools/analysis/graudit/default.nix
new file mode 100644
index 000000000000..024c582b0e39
--- /dev/null
+++ b/pkgs/development/tools/analysis/graudit/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, groff
+, which
+, zip
+}:
+
+stdenv.mkDerivation rec {
+  pname = "graudit";
+  version = "3.4";
+
+  src = fetchFromGitHub {
+    owner = "wireghoul";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-VgXlOVACvIOQJSXKsR27yL6R3QWoaKZc/t+bt+gP4gk=";
+  };
+
+  buildInputs = [ groff which zip ];
+
+  patches = [
+    ./fix-lib-path.patch
+    ./remove-fixed-prefix.patch
+    ./remove-git-test.patch
+  ];
+
+  makeFlags = [ "prefix=$(out)" ];
+
+  meta = with lib; {
+    description = "grep rough audit - source code auditing tool";
+    longDescription = ''
+      A simple script and signature sets that allows you to
+      find potential security flaws in source code using the GNU
+      utility grep.
+    '';
+    homepage = "https://github.com/wireghoul/graudit";
+    changelog = "https://github.com/wireghoul/graudit/releases/tag/v${version}";
+    license = licenses.gpl3Only;
+    maintainers = [ maintainers.jaybosamiya ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/development/tools/analysis/graudit/fix-lib-path.patch b/pkgs/development/tools/analysis/graudit/fix-lib-path.patch
new file mode 100644
index 000000000000..67f3d6391c30
--- /dev/null
+++ b/pkgs/development/tools/analysis/graudit/fix-lib-path.patch
@@ -0,0 +1,23 @@
+diff --git a/graudit b/graudit
+index 70626e6..0e458b0 100755
+--- a/graudit
++++ b/graudit
+@@ -94,6 +94,9 @@ listdb () {
+     if [ -d "$basedir"/signatures/ ]; then
+         ls -1 "$basedir"/signatures/*.db 2>/dev/null
+     fi
++    if [ -d "$basedir"/../share/graudit/ ]; then
++        ls -1 "$basedir"/../share/graudit/*.db 2>/dev/null
++    fi
+     if [ -d "$basedir"/misc/ ]; then
+         ls -1 "$basedir"/misc/*.db 2>/dev/null
+     fi
+@@ -175,6 +178,8 @@ elif [ -f "$HOME/.graudit/$sigdb.db" ]; then
+     database="$HOME/.graudit/$sigdb.db"
+ elif [ -f "$basedir/signatures/$sigdb.db" ]; then
+     database="$basedir/signatures/$sigdb.db"
++elif [ -f "$basedir/../share/graudit/$sigdb.db" ]; then
++    database="$basedir/../share/graudit/$sigdb.db"
+ elif [ -f "$basedir/misc/$sigdb.db" ]; then
+     database="$basedir/misc/$sigdb.db"
+ elif [ -f "$HOME/graudit/signatures/$sigdb.db" ]; then
diff --git a/pkgs/development/tools/analysis/graudit/remove-fixed-prefix.patch b/pkgs/development/tools/analysis/graudit/remove-fixed-prefix.patch
new file mode 100644
index 000000000000..4f85b2ba0d0e
--- /dev/null
+++ b/pkgs/development/tools/analysis/graudit/remove-fixed-prefix.patch
@@ -0,0 +1,12 @@
+diff --git a/Makefile b/Makefile
+index b685fae..d1b7073 100644
+--- a/Makefile
++++ b/Makefile
+@@ -2,7 +2,6 @@
+ # graudit makefile
+ ###
+ 
+-prefix = /usr
+ dataroot = $(prefix)/share
+ datadir = $(dataroot)/graudit
+ bindir = $(prefix)/bin
diff --git a/pkgs/development/tools/analysis/graudit/remove-git-test.patch b/pkgs/development/tools/analysis/graudit/remove-git-test.patch
new file mode 100644
index 000000000000..3ab1932d3fe9
--- /dev/null
+++ b/pkgs/development/tools/analysis/graudit/remove-git-test.patch
@@ -0,0 +1,11 @@
+diff --git a/t/git-test.sh b/t/git-test.sh
+index b5acd87..3ae7fd3 100755
+--- a/t/git-test.sh
++++ b/t/git-test.sh
+@@ -6,6 +6,4 @@ test_description='graudit repo tests'
+ . ./test-lib.sh
+ 
+ # TESTS
+-test_expect_success 'No outstanding commits' 'git status|grep "working tree clean"'
+-test_expect_code 1 'No outstanding push/pulls' 'git status|grep "# Your branch is"'
+ test_done
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8e21d9b8cdd8..f74aaf87ee38 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16864,6 +16864,8 @@ with pkgs;
   gradle_7 = callPackage gradle-packages.gradle_7 { };
   gradle = gradle_7;
 
+  graudit = callPackage ../development/tools/analysis/graudit { };
+
   grcov = callPackage ../development/tools/misc/grcov { };
 
   gperf = callPackage ../development/tools/misc/gperf { };
