From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/62] namazu: remove after being marked broken for over one year
Date: Fri, 11 Dec 2020 03:29:23 +0000
Message-ID: <106625.patch.f0ef36a573c8@nixpkgs.nixlore.dev>
In-Reply-To: <106625@nixpkgs.nixlore.dev>
References: <106625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106625/commits/f0ef36a573c812d0be78635c72935069c3aab0f2
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was marked in commit 04d4d0000f7b6eb6b06bbab5eb608798dd4544e1 by Luca Bruno on 2016-03-30 (commited on 2016-03-30)
---
 pkgs/tools/text/namazu/default.nix | 44 ------------------------------
 pkgs/top-level/all-packages.nix    |  2 --
 2 files changed, 46 deletions(-)
 delete mode 100644 pkgs/tools/text/namazu/default.nix

diff --git a/pkgs/tools/text/namazu/default.nix b/pkgs/tools/text/namazu/default.nix
deleted file mode 100644
index 93fc9dc75de7..000000000000
--- a/pkgs/tools/text/namazu/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{ fetchurl, stdenv, perl }:
-
-stdenv.mkDerivation rec {
-  name = "namazu-2.0.21";
-
-  src = fetchurl {
-    url = "http://namazu.org/stable/${name}.tar.gz";
-    sha256 = "1xvi7hrprdchdpzhg3fvk4yifaakzgydza5c0m50h1yvg6vay62w";
-  };
-
-  buildInputs = [ perl ];
-
-  # First install the `File::MMagic' Perl module.
-  preConfigure = ''
-    ( cd File-MMagic &&                              \
-      perl Makefile.PL                               \
-        LIB="$out/${perl.libPrefix}/${perl.version}" \
-        INSTALLSITEMAN3DIR="$out/man" &&             \
-      make && make install )
-    export PERL5LIB="$out/${perl.libPrefix}/${perl.version}:$PERL5LIB"
-  '';
-
-  # FIXME: The `tests/namazu-6' test fails on GNU/Linux, presumably because
-  # phrase searching is broken somehow.  However, it doesn't fail on other
-  # platforms.
-  doCheck = !stdenv.isLinux;
-
-  meta = {
-    description = "Full-text search engine";
-
-    longDescription = ''
-      Namazu is a full-text search engine intended for easy use.  Not
-      only does it work as a small or medium scale Web search engine,
-      but also as a personal search system for email or other files.
-    '';
-
-    license = stdenv.lib.licenses.gpl2Plus;
-    homepage = "http://namazu.org/";
-
-    platforms = stdenv.lib.platforms.gnu ++ stdenv.lib.platforms.linux;  # arbitrary choice
-    maintainers = [ ];
-    broken = true; # File-MMagic is not compatible with our Perl version
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1c14b3ef462f..3459017c45b8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5858,8 +5858,6 @@ in
 
   nahid-fonts = callPackage ../data/fonts/nahid-fonts { };
 
-  namazu = callPackage ../tools/text/namazu { };
-
   nasty = callPackage ../tools/security/nasty { };
 
   nat-traverse = callPackage ../tools/networking/nat-traverse { };
