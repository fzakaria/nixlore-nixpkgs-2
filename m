From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/62] hol: remove after being marked broken for over one year
Date: Fri, 11 Dec 2020 03:29:05 +0000
Message-ID: <106625.patch.0c3ee49adfba@nixpkgs.nixlore.dev>
In-Reply-To: <106625@nixpkgs.nixlore.dev>
References: <106625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106625/commits/0c3ee49adfbad7696e0efc874f9469c08aa3f2d0
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was marked in commit f70a896094025aa0a1129f368d3a380c69ca1d59 by Robin Gloster on 2017-03-14 (commited on 2017-03-14)
---
 .../science/logic/hol/default.nix             | 88 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 2 files changed, 90 deletions(-)
 delete mode 100644 pkgs/applications/science/logic/hol/default.nix

diff --git a/pkgs/applications/science/logic/hol/default.nix b/pkgs/applications/science/logic/hol/default.nix
deleted file mode 100644
index dbafee7d6000..000000000000
--- a/pkgs/applications/science/logic/hol/default.nix
+++ /dev/null
@@ -1,88 +0,0 @@
-{stdenv, pkgs, fetchurl, graphviz, fontconfig, liberation_ttf,
- experimentalKernel ? true}:
-
-let
-  pname = "hol4";
-  vnum = "10";
-in
-
-let
-  version = "k.${vnum}";
-  longVersion = "kananaskis-${vnum}";
-  holsubdir = "hol-${longVersion}";
-  kernelFlag = if experimentalKernel then "-expk" else "-stdknl";
-in
-
-let
-  polymlEnableShared = with pkgs; lib.overrideDerivation polyml (attrs: {
-    configureFlags = [ "--enable-shared" ];
-  });
-in
-
-stdenv.mkDerivation {
-  name = "${pname}-${version}";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/hol/hol/${longVersion}/${holsubdir}.tar.gz";
-    sha256 = "0x2wxksr305h1lrbklf6p42lp09rbhb4rsh74g0l70sgapyiac9b";
-  };
-
-  buildInputs = [polymlEnableShared graphviz fontconfig liberation_ttf];
-
-  buildCommand = ''
-
-    mkdir chroot-fontconfig
-    cat ${fontconfig.out}/etc/fonts/fonts.conf > chroot-fontconfig/fonts.conf
-    sed -e 's@</fontconfig>@@' -i chroot-fontconfig/fonts.conf
-    echo "<dir>${liberation_ttf}</dir>" >> chroot-fontconfig/fonts.conf
-    echo "</fontconfig>" >> chroot-fontconfig/fonts.conf
-
-    export FONTCONFIG_FILE=$(pwd)/chroot-fontconfig/fonts.conf
-
-    mkdir -p "$out/src"
-    cd  "$out/src"
-
-    tar -xzf "$src"
-    cd ${holsubdir}
-
-    substituteInPlace tools/Holmake/Holmake_types.sml \
-      --replace "\"/bin/mv\"" "\"mv\"" \
-      --replace "\"/bin/cp\"" "\"cp\""
-
-    for f in tools/buildutils.sml help/src-sml/DOT;
-    do
-      substituteInPlace $f --replace "\"/usr/bin/dot\"" "\"${graphviz}/bin/dot\""
-    done
-
-    #sed -ie "/compute/,999 d" tools/build-sequence # for testing
-
-    poly < tools/smart-configure.sml
-
-    bin/build ${kernelFlag} -symlink
-
-    mkdir -p "$out/bin"
-    ln -st $out/bin  $out/src/${holsubdir}/bin/*
-    # ln -s $out/src/hol4.${version}/bin $out/bin
-  '';
-
-  meta = with stdenv.lib; {
-    description = "Interactive theorem prover based on Higher-Order Logic";
-    longDescription = ''
-      HOL4 is the latest version of the HOL interactive proof
-      assistant for higher order logic: a programming environment in
-      which theorems can be proved and proof tools
-      implemented. Built-in decision procedures and theorem provers
-      can automatically establish many simple theorems (users may have
-      to prove the hard theorems themselves!) An oracle mechanism
-      gives access to external programs such as SMT and BDD
-      engines. HOL4 is particularly suitable as a platform for
-      implementing combinations of deduction, execution and property
-      checking.
-    '';
-    homepage = "http://hol.sourceforge.net/";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ mudri ];
-    platforms = with platforms; linux;
-    broken = true;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1f8ec0f5e773..7e604f757c24 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26942,8 +26942,6 @@ in
   glucose = callPackage ../applications/science/logic/glucose { };
   glucose-syrup = callPackage ../applications/science/logic/glucose/syrup.nix { };
 
-  hol = callPackage ../applications/science/logic/hol { };
-
   inherit (ocamlPackages) hol_light;
 
   hologram = callPackage ../tools/security/hologram { };
