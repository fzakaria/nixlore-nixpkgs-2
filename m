From: "Yuriy Chumak" <yuriy.chumak@mail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ol: init at 2.4
Date: Mon, 13 Mar 2023 00:20:26 +0000
Message-ID: <220919.patch.abf4bb2b47dd@nixpkgs.nixlore.dev>
In-Reply-To: <220919@nixpkgs.nixlore.dev>
References: <220919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220919/commits/abf4bb2b47dd35e3939ca34f5c9e913773daa36b
X-GitHub-Login: yuriy-chumak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ol/default.nix | 36 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/compilers/ol/default.nix

diff --git a/pkgs/development/compilers/ol/default.nix b/pkgs/development/compilers/ol/default.nix
new file mode 100644
index 000000000000..a39bca6036b3
--- /dev/null
+++ b/pkgs/development/compilers/ol/default.nix
@@ -0,0 +1,36 @@
+{ lib, stdenv, fetchFromGitHub, makeWrapper, unixtools }:
+
+stdenv.mkDerivation rec {
+  pname = "ol";
+  version = "2.4";
+
+  src = fetchFromGitHub {
+    owner  = "yuriy-chumak";
+    repo   = "ol";
+    rev    = version;
+    sha256 = "0fyxvip4nmih866s7x4v52226crjda7pw3mmva34nckg33a8gapv";
+  };
+
+  nativeBuildInputs = [ makeWrapper unixtools.xxd ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "Purely functional dialect of Lisp";
+    homepage = "https://yuriy-chumak.github.io/ol/";
+    longDescription = ''
+      Otus Lisp (Ol in short) is a purely functional dialect of Lisp.
+
+      It implements an extended subset of the R<sup>7</sup>RS Scheme
+      ([PDF](https://small.r7rs.org/attachment/r7rs.pdf)), including
+      but not limited to some SRFIs. It is tiny (~100KB), embeddable
+      and cross-platform.  Provides a portable, high-level interface
+      to call code written in another language.
+    '';
+    license = with licenses; [ lgpl3 mit ];
+    platforms = platforms.all;
+    maintainers = with lib.maintainers; [ yuriy-chumak ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f29ace2fd102..bea33b217e50 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10525,6 +10525,8 @@ with pkgs;
 
   oh-my-zsh = callPackage ../shells/zsh/oh-my-zsh { };
 
+  ol = callPackage ../development/compilers/ol { };
+
   ola = callPackage ../applications/misc/ola { };
 
   olive-editor = libsForQt5.callPackage ../applications/video/olive-editor {
