From: "Leonid Belyaev" <belyaev.l@northeastern.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add leonid
Date: Mon, 22 May 2023 03:43:17 +0000
Message-ID: <233342.patch.18ca51617f8c@nixpkgs.nixlore.dev>
In-Reply-To: <233342@nixpkgs.nixlore.dev>
References: <233342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233342/commits/18ca51617f8ccd7095b57fcc762c4c5de20b4a29
X-GitHub-Login: aeblyve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       |  6 ++++++
 pkgs/tools/text/epub2txt2/default.nix | 26 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 3 files changed, 34 insertions(+)
 create mode 100644 pkgs/tools/text/epub2txt2/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 51061e416f48..11aa8518040e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8924,6 +8924,12 @@
     githubId = 1572058;
     name = "Leonardo Cecchi";
   };
+  leonid = {
+    email = "belyaev.l@northeastern.edu";
+    github = "leonidbelyaev";
+    githubId = 77865363;
+    name = "Leonid Belyaev";
+  };
   leshainc = {
     email = "leshainc@fomalhaut.me";
     github = "LeshaInc";
diff --git a/pkgs/tools/text/epub2txt2/default.nix b/pkgs/tools/text/epub2txt2/default.nix
new file mode 100644
index 000000000000..3ce0695712f0
--- /dev/null
+++ b/pkgs/tools/text/epub2txt2/default.nix
@@ -0,0 +1,26 @@
+{ lib, stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  pname = "epub2txt2";
+  version = "2.06";
+
+  src = fetchFromGitHub {
+    owner = "kevinboone";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-zzcig5XNh9TqUHginsfoC47WrKavqi6k6ezir+OOMJk=";
+  };
+
+  preConfigure = ''
+   sed -i Makefile -e 's!DESTDIR)!out)!'
+   sed -i Makefile -e 's!/usr!!'
+  '';
+
+  meta = {
+    description = "A simple command-line utility for Linux, for extracting text from EPUB documents.";
+    homepage = "https://github.com/kevinboone/epub2txt2";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.leonid ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3c2a437a0b52..2871f97c531d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7067,6 +7067,8 @@ with pkgs;
 
   engauge-digitizer = libsForQt5.callPackage ../applications/science/math/engauge-digitizer { };
 
+  epub2txt2 = callPackage ../tools/text/epub2txt2 { };
+
   epubcheck = callPackage ../tools/text/epubcheck { };
 
   evil-winrm = callPackage ../tools/security/evil-winrm { };
