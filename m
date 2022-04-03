From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/39] imatix_gsl: remove after being marked broken for over two years
Date: Sun, 03 Apr 2022 11:46:57 +0000
Message-ID: <167027.patch.b4713da648a4@nixpkgs.nixlore.dev>
In-Reply-To: <167027@nixpkgs.nixlore.dev>
References: <167027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167027/commits/b4713da648a425a9f8cf9b44828e5281ff99d6ba
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was marked in commit 5ee52f9d4e620c908a733070b2e9fab668678f4a by xeji on 2018-04-10 (commited on 2018-04-12)
---
 pkgs/development/tools/imatix_gsl/default.nix | 30 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 2 files changed, 32 deletions(-)
 delete mode 100644 pkgs/development/tools/imatix_gsl/default.nix

diff --git a/pkgs/development/tools/imatix_gsl/default.nix b/pkgs/development/tools/imatix_gsl/default.nix
deleted file mode 100644
index ad729923d67a..000000000000
--- a/pkgs/development/tools/imatix_gsl/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, pcre } :
-
-stdenv.mkDerivation {
-  pname = "imatix_gsl";
-  version = "4.1";
-
-  src = fetchFromGitHub {
-    owner = "imatix";
-    repo = "gsl";
-    rev = "72192d0d9de17de08d9379602d6482b4e5d402d0";
-    sha256 = "1apy11avgqc27xlczyjh15y10qjdyqsqab1wrl2067qgpdiy58w7";
-  };
-
-  buildInputs = [ pcre ];
-
-  CCNAME = "cc";
-
-  postPatch = "sed -e 's,/usr/bin/install,install,g' -i src/Makefile";
-  preBuild = "cd src";
-  installFlags = [ "DESTDIR=$(out)" ];
-
-  meta = with lib; {
-    license = licenses.gpl3Plus;
-    homepage = "https://github.com/imatix/gsl/";
-    description = "A universal code generator";
-    platforms = platforms.unix;
-    maintainers = [ maintainers.moosingin3space ];
-    broken = stdenv.isLinux; # 2018-04-10
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 73327a714a1e..6e97dab642aa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34727,8 +34727,6 @@ with pkgs;
 
   tomb = callPackage ../os-specific/linux/tomb {};
 
-  imatix_gsl = callPackage ../development/tools/imatix_gsl {};
-
   sccache = callPackage ../development/tools/misc/sccache {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
