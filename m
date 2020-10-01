From: =?utf-8?q?Hauke_L=C3=B6ffler?= <hloeffler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rgxg init
Date: Thu, 01 Oct 2020 16:45:50 +0000
Message-ID: <99302.patch.cc99f0daa966@nixpkgs.nixlore.dev>
In-Reply-To: <99302@nixpkgs.nixlore.dev>
References: <99302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99302/commits/cc99f0daa966af8d52c7e11797edaa1b6fa13716
X-GitHub-Login: hloeffler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix  |  6 ++++++
 pkgs/tools/text/rgxg/default.nix | 30 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 3 files changed, 38 insertions(+)
 create mode 100644 pkgs/tools/text/rgxg/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 33e34fbab333..8c1bd1c570f3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9716,4 +9716,10 @@
       fingerprint = "D446 E58D 87A0 31C7 EC15  88D7 B461 2924 45C6 E696";
     }];
   };
+  hloeffler = {
+    name = "Hauke Löffler";
+    email = "nix@hauke-loeffler.de";
+    github = "hloeffler";
+    githubId = 6627191;
+  };
 }
diff --git a/pkgs/tools/text/rgxg/default.nix b/pkgs/tools/text/rgxg/default.nix
new file mode 100644
index 000000000000..94bba3cbb350
--- /dev/null
+++ b/pkgs/tools/text/rgxg/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  pname = "rgxg";
+  version = "0.1.2";
+
+  src = fetchurl {
+    url = "https://github.com/rgxg/rgxg/releases/download/v${version}/rgxg-${version}.tar.gz";
+    sha256 = "554741f95dcc320459875c248e2cc347b99f809d9555c957d763d3d844e917c6";
+  };
+
+  outputs = [ "bin" "doc" "man" "dev" "lib" "out" ];
+
+ doInstallCheck = true;
+ installCheckTarget = "check";
+
+ postInstallCheck = ''
+   $bin/bin/rgxg help >/dev/null
+ '';
+
+  meta = with stdenv.lib; {
+    description = ''rgxg (ReGular eXpression Generator) is a C library and a command-line tool
+    to generate (extended) regular expressions.'';
+    license = licenses.zlib;
+    maintainers = with maintainers; [ hloeffler ];
+    homepage = "https://rgxg.github.io/";
+    downloadPage = "https://github.com/rgxg/rgxg/releases";
+    inherit version;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f3b4ebdcb940..efec953e86c3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9581,6 +9581,8 @@ in
 
   rgbds = callPackage ../development/compilers/rgbds { };
 
+  rgxg = callPackage ../tools/text/rgxg { };
+
   rocclr = callPackage ../development/libraries/rocclr {
     inherit (llvmPackages_rocm) clang;
   };
