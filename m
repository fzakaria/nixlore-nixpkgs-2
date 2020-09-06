From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elasticmq: remove in favour of elasticmq-server
Date: Sun, 06 Sep 2020 14:16:09 +0000
Message-ID: <97291.patch.1e3b34fb5f01@nixpkgs.nixlore.dev>
In-Reply-To: <97291@nixpkgs.nixlore.dev>
References: <97291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97291/commits/1e3b34fb5f01d0dc763636c562b28374220e39c0
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the elasticmq package is very old and hasn't seen any non-automatic updates
since its introduction. newer releases are packaged as elasticmq-server
---
 pkgs/servers/elasticmq/default.nix | 40 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 pkgs/top-level/all-packages.nix    |  4 ---
 3 files changed, 1 insertion(+), 44 deletions(-)
 delete mode 100644 pkgs/servers/elasticmq/default.nix

diff --git a/pkgs/servers/elasticmq/default.nix b/pkgs/servers/elasticmq/default.nix
deleted file mode 100644
index b27a8decb5e9..000000000000
--- a/pkgs/servers/elasticmq/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ lib, stdenv, fetchurl, jre, makeWrapper, which }:
-
-stdenv.mkDerivation rec {
-  name = "elasticmq-0.5";
-
-  src = fetchurl {
-    url = "https://github.com/downloads/adamw/elasticmq/${name}.tar.gz";
-    sha256 = "1zpv3vzairprh4x9fia82qqr14kf5hpxq1r90mn4ww7ighbv9pf1";
-  };
-
-  buildInputs = [ makeWrapper ];
-
-  installPhase =
-    ''
-      mkdir -p $out/bin
-      cp -prd lib conf $out/
-
-      cp bin/run.sh $out/bin/elasticmq
-      substituteInPlace $out/bin/elasticmq --replace '-DBASEDIR=$BASEDIR' '-DBASEDIR=''${ELASTICMQ_DATA_PREFIX:-.}'
-
-      wrapProgram $out/bin/elasticmq --prefix PATH : "${lib.makeBinPath [ which jre ]}"
-    '';
-
-  meta = {
-    homepage = "https://github.com/adamw/elasticmq";
-    description = "Message queueing system with Java, Scala and Amazon SQS-compatible interfaces";
-    longDescription =
-      ''
-        ElasticMQ is a message queueing system with Java, Scala and
-        Amazon SQS-compatible interfaces.  You should set the
-        environment ELASTICMQ_DATA_PREFIX to a writable directory
-        where ElasticMQ will store its data and log files.  It also
-        looks for its configuration file in
-        $ELASTICMQ_DATA_PREFIX/conf/Default.scala.  You can use the
-        Default.scala included in the distribution as a template.
-      '';
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d5374158a106..189992db8026 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -139,6 +139,7 @@ mapAliases ({
   draftsight = throw "draftsight has been removed, no longer available as freeware"; # added 2020-08-14
   dvb_apps = throw "dvb_apps has been removed."; # added 2020-11-03
   dwarf_fortress = dwarf-fortress; # added 2016-01-23
+  elasticmq = throw "elasticmq has been removed in favour of elasticmq-server-bin"; # added 2021-01-17
   emacsPackagesGen = emacsPackagesFor; # added 2018-08-18
   emacsPackagesNgGen = emacsPackagesFor; # added 2018-08-18
   emacsPackagesNgFor = emacsPackagesFor; # added 2019-08-07
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d5396d4d32ba..8219a60f3209 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17668,10 +17668,6 @@ in
 
   biboumi = callPackage ../servers/xmpp/biboumi { };
 
-  elasticmq = callPackage ../servers/elasticmq {
-    jre = jre8; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
-  };
-
   elasticmq-server-bin = callPackage ../servers/elasticmq-server-bin {
     jre = jre8; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
     jdk = jdk8; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
