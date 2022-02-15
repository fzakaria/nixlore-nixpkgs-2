From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] hydra-unstable: 2021-08-11 -> 2021-12-17
Date: Tue, 15 Feb 2022 19:53:02 +0000
Message-ID: <160202.patch.956bda49408f@nixpkgs.nixlore.dev>
In-Reply-To: <160202@nixpkgs.nixlore.dev>
References: <160202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160202/commits/956bda49408f9132b6d5b9df74d2f8019667c583
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds some new required deps too.
Apply nixpkgs-fmt.
Enable doCheck (tests).

(cherry picked from commit 5898812d2ff0bf793373266c277b0717470d7e0b)
---
 pkgs/development/tools/misc/hydra/common.nix  | 252 ++++++++++++------
 pkgs/development/tools/misc/hydra/default.nix |   6 +-
 pkgs/top-level/perl-packages.nix              |  15 ++
 3 files changed, 189 insertions(+), 84 deletions(-)

diff --git a/pkgs/development/tools/misc/hydra/common.nix b/pkgs/development/tools/misc/hydra/common.nix
index 1ae54d629acc..2c8a525fcad7 100644
--- a/pkgs/development/tools/misc/hydra/common.nix
+++ b/pkgs/development/tools/misc/hydra/common.nix
@@ -1,24 +1,65 @@
-{ stdenv, nix, perlPackages, buildEnv
-, makeWrapper, autoconf, automake, libtool, unzip, pkg-config, sqlite, libpqxx_6
-, top-git, mercurial, darcs, subversion, breezy, openssl, bzip2, libxslt
-, perl, postgresql, nukeReferences, git, boehmgc, nlohmann_json
-, docbook_xsl, openssh, gnused, coreutils, findutils, gzip, xz, gnutar
-, rpm, dpkg, cdrkit, pixz, lib, boost, autoreconfHook, src ? null, version ? null
-, migration ? false, patches ? []
-, tests ? {}, mdbook
+{ stdenv
+, nix
+, perlPackages
+, buildEnv
+, makeWrapper
+, autoconf
+, automake
+, libtool
+, unzip
+, pkg-config
+, sqlite
+, libpqxx_6
+, top-git
+, mercurial
+, darcs
+, subversion
+, breezy
+, openssl
+, bzip2
+, libxslt
+, perl
+, postgresql
+, nukeReferences
+, git
+, boehmgc
+, nlohmann_json
+, docbook_xsl
+, openssh
+, gnused
+, coreutils
+, findutils
+, gzip
+, xz
+, gnutar
+, rpm
+, dpkg
+, cdrkit
+, pixz
+, lib
+, boost
+, autoreconfHook
+, src ? null
+, version ? null
+, migration ? false
+, patches ? [ ]
+, tests ? { }
+, mdbook
+, foreman
+, python3
+, libressl
 }:
 
 with stdenv;
 
 if lib.versions.major nix.version == "1"
-  then throw "This Hydra version doesn't support Nix 1.x"
+then throw "This Hydra version doesn't support Nix 1.x"
 else
 
-let
-  perlDeps = buildEnv {
-    name = "hydra-perl-deps";
-    paths = with perlPackages; lib.closePropagation
-      [ ModulePluggable
+  let
+    perlDeps = buildEnv {
+      name = "hydra-perl-deps";
+      paths = with perlPackages; lib.closePropagation [
         CatalystActionREST
         CatalystAuthenticationStoreDBIxClass
         CatalystDevel
@@ -36,107 +77,156 @@ let
         CatalystViewDownload
         CatalystViewJSON
         CatalystViewTT
-        CatalystXScriptServerStarman
         CatalystXRoleApplicator
+        CatalystXScriptServerStarman
         CryptPassphrase
         CryptPassphraseArgon2
         CryptRandPasswd
-        DBDPg
-        DBDSQLite
         DataDump
         DateTime
+        DBDPg
+        DBDSQLite
         DigestSHA1
         EmailMIME
         EmailSender
-        FileSlurp
+        FileSlurper
         IOCompress
         IPCRun
         JSON
-        JSONAny
+        JSONMaybeXS
         JSONXS
+        ListSomeUtils
         LWP
         LWPProtocolHttps
+        ModulePluggable
         NetAmazonS3
         NetPrometheus
         NetStatsd
         PadWalker
+        ParallelForkManager
+        PerlCriticCommunity
         PrometheusTinyShared
-        Readonly
-        SQLSplitStatement
+        ReadonlyX
         SetScalar
+        SQLSplitStatement
         Starman
         StringCompareConstantTime
         SysHostnameLong
         TermSizeAny
+        Test2Harness
+        TestPostgreSQL
         TextDiff
         TextTable
         XMLSimple
         YAML
+        boehmgc
+        git
         nix
         nix.perl-bindings
-        git
-        boehmgc
       ];
-  };
-in stdenv.mkDerivation rec {
-  pname = "hydra";
-
-  inherit stdenv src version patches;
-
-  buildInputs =
-    [ makeWrapper autoconf automake libtool unzip nukeReferences sqlite libpqxx_6
-      top-git mercurial /*darcs*/ subversion breezy openssl bzip2 libxslt
-      perlDeps perl nix
+    };
+  in
+  stdenv.mkDerivation rec {
+    pname = "hydra";
+
+    inherit stdenv src version patches;
+
+    buildInputs = [
+      makeWrapper
+      autoconf
+      automake
+      libtool
+      unzip
+      nukeReferences
+      sqlite
+      libpqxx_6
+      top-git
+      mercurial
+      darcs
+      subversion
+      breezy
+      openssl
+      bzip2
+      libxslt
+      perlDeps
+      perl
+      nix
       postgresql # for running the tests
       nlohmann_json
       boost
+      pixz
+    ];
+
+    hydraPath = lib.makeBinPath ([
+      sqlite
+      subversion
+      openssh
+      nix
+      coreutils
+      findutils
+      pixz
+      gzip
+      bzip2
+      xz
+      gnutar
+      unzip
+      git
+      top-git
+      mercurial /*darcs*/
+      gnused
+      breezy
+    ] ++ lib.optionals stdenv.isLinux [ rpm dpkg cdrkit ]);
+
+    nativeBuildInputs = [ autoreconfHook pkg-config mdbook ];
+
+    configureFlags = [ "--with-docbook-xsl=${docbook_xsl}/xml/xsl/docbook" ];
+
+    checkInputs = [
+      foreman
+      python3
+      libressl.nc
     ];
 
-  hydraPath = lib.makeBinPath (
-    [ sqlite subversion openssh nix coreutils findutils pixz
-      gzip bzip2 xz gnutar unzip git top-git mercurial /*darcs*/ gnused breezy
-    ] ++ lib.optionals stdenv.isLinux [ rpm dpkg cdrkit ] );
-
-  nativeBuildInputs = [ autoreconfHook pkg-config mdbook ];
-
-  configureFlags = [ "--with-docbook-xsl=${docbook_xsl}/xml/xsl/docbook" ];
-
-  NIX_CFLAGS_COMPILE = "-pthread";
-
-  shellHook = ''
-    PATH=$(pwd)/src/script:$(pwd)/src/hydra-eval-jobs:$(pwd)/src/hydra-queue-runner:$(pwd)/src/hydra-evaluator:$PATH
-    PERL5LIB=$(pwd)/src/lib:$PERL5LIB;
-  '';
-
-  enableParallelBuilding = true;
-
-  preCheck = ''
-    patchShebangs .
-    export LOGNAME=''${LOGNAME:-foo}
-  '';
-
-  postInstall = ''
-    mkdir -p $out/nix-support
-    for i in $out/bin/*; do
-        read -n 4 chars < $i
-        if [[ $chars =~ ELF ]]; then continue; fi
-        wrapProgram $i \
-            --prefix PERL5LIB ':' $out/libexec/hydra/lib:$PERL5LIB \
-            --prefix PATH ':' $out/bin:$hydraPath \
-            --set HYDRA_RELEASE ${version} \
-            --set HYDRA_HOME $out/libexec/hydra \
-            --set NIX_RELEASE ${nix.name or "unknown"}
-    done
-  ''; # */
-
-  dontStrip = true;
-
-  passthru = { inherit perlDeps migration tests; };
-
-  meta = with lib; {
-    description = "Nix-based continuous build system";
-    license = licenses.gpl3;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ ];
-  };
-}
+    NIX_CFLAGS_COMPILE = "-pthread";
+
+    shellHook = ''
+      PATH=$(pwd)/src/script:$(pwd)/src/hydra-eval-jobs:$(pwd)/src/hydra-queue-runner:$(pwd)/src/hydra-evaluator:$PATH
+      PERL5LIB=$(pwd)/src/lib:$PERL5LIB;
+    '';
+
+    enableParallelBuilding = true;
+
+    preCheck = ''
+      patchShebangs .
+      export LOGNAME=''${LOGNAME:-foo}
+      # set $HOME for bzr so it can create its trace file
+      export HOME=$(mktemp -d)
+    '';
+
+    postInstall = ''
+      mkdir -p $out/nix-support
+      for i in $out/bin/*; do
+          read -n 4 chars < $i
+          if [[ $chars =~ ELF ]]; then continue; fi
+          wrapProgram $i \
+              --prefix PERL5LIB ':' $out/libexec/hydra/lib:$PERL5LIB \
+              --prefix PATH ':' $out/bin:$hydraPath \
+              --set HYDRA_RELEASE ${version} \
+              --set HYDRA_HOME $out/libexec/hydra \
+              --set NIX_RELEASE ${nix.name or "unknown"}
+      done
+    ''; # */
+
+    dontStrip = true;
+
+    doCheck = true;
+
+    passthru = { inherit perlDeps migration tests; };
+
+    meta = with lib; {
+      description = "Nix-based continuous build system";
+      license = licenses.gpl3;
+      platforms = platforms.linux;
+      maintainers = with maintainers; [ lheckemann mindavi das_j ];
+    };
+  }
diff --git a/pkgs/development/tools/misc/hydra/default.nix b/pkgs/development/tools/misc/hydra/default.nix
index 1688e92c8441..eb55cc5f642e 100644
--- a/pkgs/development/tools/misc/hydra/default.nix
+++ b/pkgs/development/tools/misc/hydra/default.nix
@@ -2,12 +2,12 @@
 
 {
   hydra-unstable = callPackage ./common.nix {
-    version = "2021-08-11";
+    version = "2021-12-17";
     src = fetchFromGitHub {
       owner = "NixOS";
       repo = "hydra";
-      rev = "9bce425c3304173548d8e822029644bb51d35263";
-      sha256 = "sha256-tGzwKNW/odtAYcazWA9bPVSmVXMGKfXsqCA1UYaaxmU=";
+      rev = "e1e5fafdff63c1e1595d2edb8c9854710211a0d7";
+      sha256 = "sha256-JPkw3heasqX9iWju7BWjKDsyoS+HmLIKM2ibwHq5+Ko=";
     };
     nix = nixVersions.unstable;
 
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 85a7f7b19886..6cc6f6d03172 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -18982,6 +18982,21 @@ let
     };
   };
 
+  ReadonlyX = buildPerlModule {
+    pname = "ReadonlyX";
+    version = "1.04";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/S/SA/SANKO/ReadonlyX-1.04.tar.gz";
+      sha256 = "81bb97dba93ac6b5ccbce04a42c3590eb04557d75018773ee18d5a30fcf48188";
+    };
+    buildInputs = [ ModuleBuildTiny TestFatal ];
+    meta = {
+      homepage = "https://github.com/sanko/readonly";
+      description = "Faster facility for creating read-only scalars, arrays, hashes";
+      license = lib.licenses.artistic2;
+    };
+  };
+
   ReadonlyXS = buildPerlPackage {
     pname = "Readonly-XS";
     version = "1.05";
