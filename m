From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/62] plm: remove after being marked broken for over one year
Date: Fri, 11 Dec 2020 03:29:39 +0000
Message-ID: <106625.patch.2e728c75d7c6@nixpkgs.nixlore.dev>
In-Reply-To: <106625@nixpkgs.nixlore.dev>
References: <106625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106625/commits/2e728c75d7c6072ed724c7febc37bbf8afa163b9
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was marked in commit ee54f1f8173e99018027706a58255714df483827 by Markus Kowalewski on 2018-09-02 (commited on 2018-09-02)
---
 .../science/programming/plm/default.nix       | 36 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 2 files changed, 38 deletions(-)
 delete mode 100644 pkgs/applications/science/programming/plm/default.nix

diff --git a/pkgs/applications/science/programming/plm/default.nix b/pkgs/applications/science/programming/plm/default.nix
deleted file mode 100644
index ebfb6471c632..000000000000
--- a/pkgs/applications/science/programming/plm/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{stdenv, fetchurl, makeWrapper, jre, gcc, valgrind}:
-# gcc and valgrind are not strict dependencies, they could be made
-# optional. They are here because plm can only help you learn C if you
-# have them installed.
-stdenv.mkDerivation rec {
-  major = "2";
-  minor = "5";
-  version = "${major}-${minor}";
-  pname = "plm";
-
-  src = fetchurl {
-    url = "http://webloria.loria.fr/~quinson/Teaching/PLM/plm-${major}_${minor}.jar";
-    sha256 = "0m17cxa3nxi2cbswqvlfzp0mlfi3wrkw8ry2xhkxy6aqzm2mlgcc";
-    name = "${pname}-${version}.jar";
-  };
-
-  buildInputs = [ makeWrapper jre gcc valgrind ];
-
-  phases = [ "installPhase" ];
-
-  installPhase = ''
-    mkdir -p "$prefix/bin"
-
-    makeWrapper ${jre}/bin/java $out/bin/plm \
-      --add-flags "-jar $src" \
-      --prefix PATH : "$PATH"
-  '';
-
-  meta = with stdenv.lib; {
-    description = "Free cross-platform programming exerciser";
-    license = licenses.gpl3;
-    maintainers = [ ];
-    platforms = stdenv.lib.platforms.all;
-    broken = true;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4a9ff9fca530..3e2121abb334 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26800,8 +26800,6 @@ in
 
   groove = callPackage ../applications/science/programming/groove { };
 
-  plm = callPackage ../applications/science/programming/plm { };
-
   scyther = callPackage ../applications/science/programming/scyther { };
 
   ### SCIENCE/LOGIC
