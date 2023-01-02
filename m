From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cvs2svn: drop
Date: Mon, 02 Jan 2023 17:44:26 +0000
Message-ID: <208782.patch.0a8da33a3164@nixpkgs.nixlore.dev>
In-Reply-To: <208782@nixpkgs.nixlore.dev>
References: <208782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208782/commits/0a8da33a31643a3bf11756cfc9870cdf905dd2f6
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/cvs2svn/default.nix    | 40 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 1 insertion(+), 42 deletions(-)
 delete mode 100644 pkgs/applications/version-management/cvs2svn/default.nix

diff --git a/pkgs/applications/version-management/cvs2svn/default.nix b/pkgs/applications/version-management/cvs2svn/default.nix
deleted file mode 100644
index a5903b7266e4..000000000000
--- a/pkgs/applications/version-management/cvs2svn/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ lib, fetchurl, makeWrapper
-, pypy2Packages
-, cvs, subversion, git, breezy
-, installShellFiles
-}:
-
-pypy2Packages.buildPythonApplication  rec {
-  pname = "cvs2svn";
-  version = "2.5.0";
-
-  src = fetchurl {
-    url = "https://github.com/mhagger/cvs2svn/releases/download/${version}/${pname}-${version}.tar.gz";
-    sha256 = "1ska0z15sjhyfi860rjazz9ya1gxbf5c0h8dfqwz88h7fccd22b4";
-  };
-
-  nativeBuildInputs = [ makeWrapper installShellFiles ];
-
-  checkInputs = [ subversion git breezy ];
-
-  checkPhase = "${pypy2Packages.python.interpreter} run-tests.py";
-
-  doCheck = false; # Couldn't find node 'transaction...' in expected output tree
-
-  postInstall = ''
-    for i in bzr svn git; do
-      wrapProgram $out/bin/cvs2$i \
-          --prefix PATH : "${lib.makeBinPath [ cvs ]}"
-      $out/bin/cvs2$i --man > csv2$i.1
-      installManPage csv2$i.1
-    done
-  '';
-
-  meta = with lib; {
-    description = "A tool to convert CVS repositories to Subversion repositories";
-    homepage = "https://github.com/mhagger/cvs2svn";
-    maintainers = with maintainers; [ makefu viraptor ];
-    platforms = platforms.unix;
-    license = licenses.asl20;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 202d997f11ac..defd93c11787 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -318,6 +318,7 @@ mapAliases ({
   curaByDagoma = throw "curaByDagoma has been removed from nixpkgs, because it was unmaintained and dependent on python2 packages"; # Added 2022-01-12
   curaLulzbot = throw "curaLulzbot has been removed due to insufficient upstream support for a modern dependency chain"; # Added 2021-10-23
   cv = throw "'cv' has been renamed to/replaced by 'progress'"; # Converted to throw 2022-02-22
+  cvs2svn = throw "'cvs2svn' has been removed because it only supports pypy2"; # Added 2023-01-02
   cvs_fast_export = cvs-fast-export; # Added 2021-06-10
 
   ### D ###
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 967dcde1c9a5..ceb6142abdcd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28234,8 +28234,6 @@ with pkgs;
 
   cvsq = callPackage ../applications/version-management/cvsq { };
 
-  cvs2svn = callPackage ../applications/version-management/cvs2svn { };
-
   cwm = callPackage ../applications/window-managers/cwm { };
 
   cyclone = callPackage ../applications/audio/pd-plugins/cyclone  { };
