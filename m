From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/62] opensmt: remove after being marked broken for over one year
Date: Fri, 11 Dec 2020 03:29:32 +0000
Message-ID: <106625.patch.424438c49a98@nixpkgs.nixlore.dev>
In-Reply-To: <106625@nixpkgs.nixlore.dev>
References: <106625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106625/commits/424438c49a98039b14f4bed166ba01f27b291aff
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was marked in commit 8a7f3c36185ddb801372b3461ff65109978ab46b by Eelco Dolstra on 2014-08-08 (commited on 2014-08-08)
---
 .../science/logic/opensmt/default.nix         | 25 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 2 files changed, 27 deletions(-)
 delete mode 100644 pkgs/applications/science/logic/opensmt/default.nix

diff --git a/pkgs/applications/science/logic/opensmt/default.nix b/pkgs/applications/science/logic/opensmt/default.nix
deleted file mode 100644
index 03b3ce4ff0b7..000000000000
--- a/pkgs/applications/science/logic/opensmt/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ stdenv, fetchurl, automake, libtool, autoconf, intltool, perl
-, gmpxx, flex, bison
-}:
-
-stdenv.mkDerivation rec {
-  pname = "opensmt";
-  version = "20101017";
-
-  src = fetchurl {
-    url = "http://opensmt.googlecode.com/files/opensmt_src_${version}.tgz";
-    sha256 = "0xrky7ixjaby5x026v7hn72xh7d401w9jhccxjn0khhn1x87p2w1";
-  };
-
-  buildInputs = [ automake libtool autoconf intltool perl gmpxx flex bison ];
-
-  meta = with stdenv.lib; {
-    description = "A satisfiability modulo theory (SMT) solver";
-    maintainers = [ maintainers.raskin ];
-    platforms = platforms.linux;
-    license = licenses.gpl3;
-    homepage = "http://code.google.com/p/opensmt/";
-    broken = true;
-    downloadPage = "http://code.google.com/p/opensmt/downloads/list";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a6324689691b..fcb347a8a568 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26931,8 +26931,6 @@ in
 
   monosat = callPackage ../applications/science/logic/monosat {};
 
-  opensmt = callPackage ../applications/science/logic/opensmt { };
-
   ott = callPackage ../applications/science/logic/ott { };
 
   otter = callPackage ../applications/science/logic/otter {};
