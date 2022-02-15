From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] hydra: remove multi-version support
Date: Tue, 15 Feb 2022 19:53:06 +0000
Message-ID: <160202.patch.e979e0469509@nixpkgs.nixlore.dev>
In-Reply-To: <160202@nixpkgs.nixlore.dev>
References: <160202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160202/commits/e979e0469509d40db040e503fd12ca712bfea2c7
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a legacy of when a "stable" version of hydra existed, and this
probably won't be coming back.

This also removes some obsolete bits which have no effect on the
result of evaluation.

Unlike the original approach in #157072, we're moving the common
expression to "unstable.nix" instead. This allow putting everything in
one commit, satisfies git's rename detection, and remains bisectable.

Co-Authored-By: Bernardo Meurer <bernardo@meurer.org>
---
 pkgs/development/tools/misc/hydra/common.nix  | 239 -----------------
 pkgs/development/tools/misc/hydra/default.nix |  25 --
 .../development/tools/misc/hydra/unstable.nix | 248 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   3 +-
 4 files changed, 249 insertions(+), 266 deletions(-)
 delete mode 100644 pkgs/development/tools/misc/hydra/common.nix
 delete mode 100644 pkgs/development/tools/misc/hydra/default.nix
 create mode 100644 pkgs/development/tools/misc/hydra/unstable.nix

diff --git a/pkgs/development/tools/misc/hydra/common.nix b/pkgs/development/tools/misc/hydra/common.nix
deleted file mode 100644
index 72f700ada783..000000000000
--- a/pkgs/development/tools/misc/hydra/common.nix
+++ /dev/null
@@ -1,239 +0,0 @@
-{ stdenv
-, nix
-, perlPackages
-, buildEnv
-, makeWrapper
-, autoconf
-, automake
-, cacert
-, glibcLocales
-, libtool
-, unzip
-, pkg-config
-, sqlite
-, libpqxx_6
-, top-git
-, mercurial
-, darcs
-, subversion
-, breezy
-, openssl
-, bzip2
-, libxslt
-, perl
-, postgresql
-, nukeReferences
-, git
-, boehmgc
-, nlohmann_json
-, docbook_xsl
-, openssh
-, gnused
-, coreutils
-, findutils
-, gzip
-, xz
-, gnutar
-, rpm
-, dpkg
-, cdrkit
-, pixz
-, lib
-, boost
-, autoreconfHook
-, src ? null
-, version ? null
-, migration ? false
-, patches ? [ ]
-, tests ? { }
-, mdbook
-, foreman
-, python3
-, libressl
-}:
-
-with stdenv;
-
-if lib.versions.major nix.version == "1"
-then throw "This Hydra version doesn't support Nix 1.x"
-else
-
-  let
-    perlDeps = buildEnv {
-      name = "hydra-perl-deps";
-      paths = with perlPackages; lib.closePropagation [
-        AuthenSASL
-        CatalystActionREST
-        CatalystAuthenticationStoreDBIxClass
-        CatalystAuthenticationStoreLDAP
-        CatalystDevel
-        CatalystPluginAccessLog
-        CatalystPluginAuthorizationRoles
-        CatalystPluginCaptcha
-        CatalystPluginPrometheusTiny
-        CatalystPluginSessionStateCookie
-        CatalystPluginSessionStoreFastMmap
-        CatalystPluginStackTrace
-        CatalystPluginUnicodeEncoding
-        CatalystTraitForRequestProxyBase
-        CatalystViewDownload
-        CatalystViewJSON
-        CatalystViewTT
-        CatalystXRoleApplicator
-        CatalystXScriptServerStarman
-        CryptPassphrase
-        CryptPassphraseArgon2
-        CryptRandPasswd
-        DataDump
-        DateTime
-        DBDPg
-        DBDSQLite
-        DigestSHA1
-        EmailMIME
-        EmailSender
-        FileSlurper
-        FileWhich
-        git
-        IOCompress
-        IPCRun
-        IPCRun3
-        JSON
-        JSONMaybeXS
-        JSONXS
-        ListSomeUtils
-        LWP
-        LWPProtocolHttps
-        ModulePluggable
-        NetAmazonS3
-        NetPrometheus
-        NetStatsd
-        PadWalker
-        ParallelForkManager
-        PerlCriticCommunity
-        PrometheusTinyShared
-        ReadonlyX
-        SetScalar
-        SQLSplitStatement
-        Starman
-        StringCompareConstantTime
-        SysHostnameLong
-        TermSizeAny
-        TermReadKey
-        Test2Harness
-        TestMore
-        TestPostgreSQL
-        TextDiff
-        TextTable
-        UUID4Tiny
-        YAML
-        XMLSimple
-        nix.perl-bindings
-      ];
-    };
-  in
-  stdenv.mkDerivation rec {
-    pname = "hydra";
-
-    inherit stdenv src version patches;
-
-    buildInputs = [
-      makeWrapper
-      autoconf
-      automake
-      libtool
-      unzip
-      nukeReferences
-      sqlite
-      libpqxx_6
-      top-git
-      mercurial
-      darcs
-      subversion
-      breezy
-      openssl
-      bzip2
-      libxslt
-      perlDeps
-      perl
-      nix
-      postgresql # for running the tests
-      nlohmann_json
-      boost
-      pixz
-    ];
-
-    hydraPath = lib.makeBinPath ([
-      sqlite
-      subversion
-      openssh
-      nix
-      coreutils
-      findutils
-      pixz
-      gzip
-      bzip2
-      xz
-      gnutar
-      unzip
-      git
-      top-git
-      mercurial /*darcs*/
-      gnused
-      breezy
-    ] ++ lib.optionals stdenv.isLinux [ rpm dpkg cdrkit ]);
-
-    nativeBuildInputs = [ autoreconfHook pkg-config mdbook ];
-
-    configureFlags = [ "--with-docbook-xsl=${docbook_xsl}/xml/xsl/docbook" ];
-
-    checkInputs = [
-      cacert
-      foreman
-      glibcLocales
-      python3
-      libressl.nc
-    ];
-
-    NIX_CFLAGS_COMPILE = "-pthread";
-
-    shellHook = ''
-      PATH=$(pwd)/src/script:$(pwd)/src/hydra-eval-jobs:$(pwd)/src/hydra-queue-runner:$(pwd)/src/hydra-evaluator:$PATH
-      PERL5LIB=$(pwd)/src/lib:$PERL5LIB;
-    '';
-
-    enableParallelBuilding = true;
-
-    preCheck = ''
-      patchShebangs .
-      export LOGNAME=''${LOGNAME:-foo}
-      # set $HOME for bzr so it can create its trace file
-      export HOME=$(mktemp -d)
-    '';
-
-    postInstall = ''
-      mkdir -p $out/nix-support
-      for i in $out/bin/*; do
-          read -n 4 chars < $i
-          if [[ $chars =~ ELF ]]; then continue; fi
-          wrapProgram $i \
-              --prefix PERL5LIB ':' $out/libexec/hydra/lib:$PERL5LIB \
-              --prefix PATH ':' $out/bin:$hydraPath \
-              --set-default HYDRA_RELEASE ${version} \
-              --set HYDRA_HOME $out/libexec/hydra \
-              --set NIX_RELEASE ${nix.name or "unknown"}
-      done
-    ''; # */
-
-    dontStrip = true;
-
-    doCheck = true;
-
-    passthru = { inherit perlDeps migration tests; };
-
-    meta = with lib; {
-      description = "Nix-based continuous build system";
-      license = licenses.gpl3;
-      platforms = platforms.linux;
-      maintainers = with maintainers; [ lheckemann mindavi das_j ];
-    };
-  }
diff --git a/pkgs/development/tools/misc/hydra/default.nix b/pkgs/development/tools/misc/hydra/default.nix
deleted file mode 100644
index 0abaab552436..000000000000
--- a/pkgs/development/tools/misc/hydra/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib, fetchFromGitHub, nixVersions, callPackage, nixosTests, fetchpatch }:
-
-{
-  hydra-unstable = callPackage ./common.nix {
-    version = "2022-02-07";
-    src = fetchFromGitHub {
-      owner = "NixOS";
-      repo = "hydra";
-      rev = "517dce285a851efd732affc084c7083aed2e98cd";
-      sha256 = "sha256-abWhd/VLNse3Gz7gcVbFANJLAhHV4nbOKjhVDmq/Zmg=";
-    };
-    nix = nixVersions.unstable;
-
-    tests = {
-      basic = nixosTests.hydra.hydra-unstable;
-    };
-
-    patches = [
-      (fetchpatch {
-        url = "https://github.com/NixOS/hydra/commit/5ae26aa7604f714dcc73edcb74fe71ddc8957f6c.patch";
-        sha256 = "sha256-wkbWo8SFbT3qwVxwkKQWpQT5Jgb1Bb51yiLTlFdDN/I=";
-      })
-    ];
-  };
-}
diff --git a/pkgs/development/tools/misc/hydra/unstable.nix b/pkgs/development/tools/misc/hydra/unstable.nix
new file mode 100644
index 000000000000..3c1ac457d584
--- /dev/null
+++ b/pkgs/development/tools/misc/hydra/unstable.nix
@@ -0,0 +1,248 @@
+{ stdenv
+, lib
+, nix
+, perlPackages
+, buildEnv
+, fetchFromGitHub
+, fetchpatch
+, makeWrapper
+, nixosTests
+, autoconf
+, automake
+, cacert
+, glibcLocales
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
+, boost
+, autoreconfHook
+, mdbook
+, foreman
+, python3
+, libressl
+}:
+
+  let
+    perlDeps = buildEnv {
+      name = "hydra-perl-deps";
+      paths = with perlPackages; lib.closePropagation [
+        AuthenSASL
+        CatalystActionREST
+        CatalystAuthenticationStoreDBIxClass
+        CatalystAuthenticationStoreLDAP
+        CatalystDevel
+        CatalystPluginAccessLog
+        CatalystPluginAuthorizationRoles
+        CatalystPluginCaptcha
+        CatalystPluginPrometheusTiny
+        CatalystPluginSessionStateCookie
+        CatalystPluginSessionStoreFastMmap
+        CatalystPluginStackTrace
+        CatalystPluginUnicodeEncoding
+        CatalystTraitForRequestProxyBase
+        CatalystViewDownload
+        CatalystViewJSON
+        CatalystViewTT
+        CatalystXRoleApplicator
+        CatalystXScriptServerStarman
+        CryptPassphrase
+        CryptPassphraseArgon2
+        CryptRandPasswd
+        DataDump
+        DateTime
+        DBDPg
+        DBDSQLite
+        DigestSHA1
+        EmailMIME
+        EmailSender
+        FileSlurper
+        FileWhich
+        git
+        IOCompress
+        IPCRun
+        IPCRun3
+        JSON
+        JSONMaybeXS
+        JSONXS
+        ListSomeUtils
+        LWP
+        LWPProtocolHttps
+        ModulePluggable
+        NetAmazonS3
+        NetPrometheus
+        NetStatsd
+        PadWalker
+        ParallelForkManager
+        PerlCriticCommunity
+        PrometheusTinyShared
+        ReadonlyX
+        SetScalar
+        SQLSplitStatement
+        Starman
+        StringCompareConstantTime
+        SysHostnameLong
+        TermSizeAny
+        TermReadKey
+        Test2Harness
+        TestMore
+        TestPostgreSQL
+        TextDiff
+        TextTable
+        UUID4Tiny
+        YAML
+        XMLSimple
+        nix.perl-bindings
+      ];
+    };
+  in
+  stdenv.mkDerivation rec {
+    pname = "hydra";
+
+    version = "2022-02-07";
+
+    src = fetchFromGitHub {
+      owner = "NixOS";
+      repo = "hydra";
+      rev = "517dce285a851efd732affc084c7083aed2e98cd";
+      sha256 = "sha256-abWhd/VLNse3Gz7gcVbFANJLAhHV4nbOKjhVDmq/Zmg=";
+    };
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
+      postgresql # for running the tests
+      nlohmann_json
+      boost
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
+      cacert
+      foreman
+      glibcLocales
+      python3
+      libressl.nc
+    ];
+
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
+              --set-default HYDRA_RELEASE ${version} \
+              --set HYDRA_HOME $out/libexec/hydra \
+              --set NIX_RELEASE ${nix.name or "unknown"}
+      done
+    ''; # */
+
+    dontStrip = true;
+
+    doCheck = true;
+
+    passthru = {
+      inherit perlDeps;
+      tests.basic = nixosTests.hydra.hydra-unstable;
+    };
+
+    patches = [
+      (fetchpatch {
+        url = "https://github.com/NixOS/hydra/commit/5ae26aa7604f714dcc73edcb74fe71ddc8957f6c.patch";
+        sha256 = "sha256-wkbWo8SFbT3qwVxwkKQWpQT5Jgb1Bb51yiLTlFdDN/I=";
+      })
+    ];
+
+    meta = with lib; {
+      description = "Nix-based continuous build system";
+      license = licenses.gpl3;
+      platforms = platforms.linux;
+      maintainers = with maintainers; [ lheckemann mindavi das_j ];
+    };
+  }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a1648d87b0aa..7d906bb2c720 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17241,8 +17241,7 @@ with pkgs;
 
   hwloc = callPackage ../development/libraries/hwloc {};
 
-  inherit (callPackage ../development/tools/misc/hydra { })
-    hydra-unstable;
+  hydra-unstable = callPackage ../development/tools/misc/hydra/unstable.nix { nix = nix_2_4; };
 
   hydra-cli = callPackage ../development/tools/misc/hydra-cli { };
 
