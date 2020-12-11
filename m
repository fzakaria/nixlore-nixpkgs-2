From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/62] imatix_gsl: remove after being marked broken for over one year
Date: Fri, 11 Dec 2020 03:29:07 +0000
Message-ID: <106625.patch.961997904f32@nixpkgs.nixlore.dev>
In-Reply-To: <106625@nixpkgs.nixlore.dev>
References: <106625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106625/commits/961997904f32d67f45ec1375eae7f434c4cf1080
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
index edba0d686dbb..000000000000
--- a/pkgs/development/tools/imatix_gsl/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ stdenv, fetchFromGitHub, pcre } :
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
-  meta = with stdenv.lib; {
-    license = licenses.gpl3Plus;
-    homepage = "https://github.com/imatix/gsl/";
-    description = "A universal code generator";
-    platforms = platforms.unix;
-    maintainers = [ maintainers.moosingin3space ];
-    broken = stdenv.isLinux; # 2018-04-10
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f16daf229ffa..adf26b279f61 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28588,8 +28588,6 @@ in
 
   tomboy = callPackage ../applications/misc/tomboy { };
 
-  imatix_gsl = callPackage ../development/tools/imatix_gsl {};
-
   sccache = callPackage ../development/tools/misc/sccache { };
 
   sequeler = callPackage ../applications/misc/sequeler { };
