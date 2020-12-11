From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/62] alliance: remove after being marked broken for over one year
Date: Fri, 11 Dec 2020 03:28:46 +0000
Message-ID: <106625.patch.bb5244724e01@nixpkgs.nixlore.dev>
In-Reply-To: <106625@nixpkgs.nixlore.dev>
References: <106625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106625/commits/bb5244724e018359ba0591d438e5a0e7d25a9782
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was marked in commit 99e74e95096a1afd19a23c5561a1177a4902e44b by Jörg Thalheim on 2017-03-06 (commited on 2017-03-06)
---
 .../science/electronics/alliance/default.nix  | 74 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 2 files changed, 76 deletions(-)
 delete mode 100644 pkgs/applications/science/electronics/alliance/default.nix

diff --git a/pkgs/applications/science/electronics/alliance/default.nix b/pkgs/applications/science/electronics/alliance/default.nix
deleted file mode 100644
index 861f6cea0b4b..000000000000
--- a/pkgs/applications/science/electronics/alliance/default.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{ stdenv, fetchurl
-, xorgproto, motif, libX11, libXt, libXpm, bison
-, flex, automake, autoconf, libtool, runtimeShell
-}:
-
-stdenv.mkDerivation rec {
-  pname = "alliance";
-  version = "5.1.1";
-
-  src = fetchurl {
-    url = "http://www-asim.lip6.fr/pub/alliance/distribution/5.0/${pname}-${version}.tar.bz2";
-    sha256 = "046c9qwl1vbww0ljm4xyxf5jpz9nq62b2q0wdz9xjimgh4c207w1";
-  };
-
-
-  nativeBuildInputs = [ libtool automake autoconf flex ];
-  buildInputs = [ xorgproto motif libX11 libXt libXpm bison ];
-
-  sourceRoot = "alliance/src/";
-
-  configureFlags = [
-    "--prefix=$(out)"
-  ];
-
-  preConfigure = ''
-    mkdir -p $out/etc
-
-    #texlive for docs seems extreme
-    mkdir -p $out/share/alliance
-    mv ./documentation $out/share/alliance
-    substituteInPlace autostuff \
-      --replace "$newdirs documentation" "$newdirs" \
-      --replace documentation Solaris
-
-    substituteInPlace sea/src/DEF_grammar_lex.l \
-      --replace "ifndef FLEX_BETA" "if (YY_FLEX_MAJOR_VERSION <= 2) && (YY_FLEX_MINOR_VERSION < 6)"
-    ./autostuff
-  '';
-
-  allianceInstaller = ''
-    #!${runtimeShell}
-    cp -v -r -n --no-preserve=mode  $out/etc/* /etc/ > /etc/alliance-install.log
-  '';
-
-  allianceUnInstaller = ''
-    #!${runtimeShell}
-    awk '{print \$3}' /etc/alliance-install.log | xargs rm
-    awk '{print \$3}' /etc/alliance-install.log | xargs rmdir
-    rm /etc/alliance-install.log
-  '';
-
-  postInstall = ''
-    sed -i "s|ALLIANCE_TOP|$out|" distrib/*.desktop
-    mkdir -p $out/share/applications
-    cp -p distrib/*.desktop $out/share/applications/
-    mkdir -p $out/icons/hicolor/48x48/apps/
-    cp -p distrib/*.png $out/icons/hicolor/48x48/apps/
-
-    echo "${allianceInstaller}" > $out/bin/alliance-install
-    chmod +x $out/bin/alliance-install
-
-    echo "${allianceUnInstaller}" > $out/bin/alliance-uninstall
-    chmod +x $out/bin/alliance-uninstall
-  '';
-
-  meta = with stdenv.lib; {
-    description = "Complete set of free CAD tools and portable libraries for VLSI design";
-    homepage = "http://www-asim.lip6.fr/recherche/alliance/";
-    license = with licenses; gpl2Plus;
-    maintainers = with maintainers; [ ];
-    platforms = with platforms; linux;
-    broken = true;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ef1b64b9b59f..cb7d26a1493a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26502,8 +26502,6 @@ in
 
   ### SCIENCE/BIOLOGY
 
-  alliance = callPackage ../applications/science/electronics/alliance { };
-
   ants = callPackage ../applications/science/biology/ants {
     inherit (darwin.apple_sdk.frameworks) Cocoa;
   };
