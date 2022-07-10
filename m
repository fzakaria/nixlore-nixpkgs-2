From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3.pkgs.influxgraph: remove
Date: Sun, 10 Jul 2022 09:21:00 +0000
Message-ID: <180950.patch.9f2c91667dd6@nixpkgs.nixlore.dev>
In-Reply-To: <180950@nixpkgs.nixlore.dev>
References: <180950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180950/commits/9f2c91667dd687fef9b92b2b5b04c610e94bf907
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to lack of maintenance.  Last upstream commit was in 2018, and
graphite_api doesn't build, is also unmaintained upstream, and will
also be removed.
---
 .../from_md/release-notes/rl-2211.section.xml |  5 ++--
 .../manual/release-notes/rl-2211.section.md   |  3 ++-
 .../python-modules/influxgraph/default.nix    | 24 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 5 files changed, 6 insertions(+), 29 deletions(-)
 delete mode 100644 pkgs/development/python-modules/influxgraph/default.nix

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
index 06aed6cca9e2..5ce32f86a2cb 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
@@ -253,8 +253,9 @@
       <listitem>
         <para>
           The <literal>services.graphite.beacon</literal> NixOS option,
-          and the <literal>python3.pkgs.graphite_beacon</literal>
-          package, has been removed due to lack of upstream maintenance.
+          and the <literal>python3.pkgs.graphite_beacon</literal> and
+          <literal>python3.pkgs.influxgraph</literal> packages, have
+          been removed due to lack of upstream maintenance.
         </para>
       </listitem>
       <listitem>
diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
index ea3aea8f542f..02f46e411e49 100644
--- a/nixos/doc/manual/release-notes/rl-2211.section.md
+++ b/nixos/doc/manual/release-notes/rl-2211.section.md
@@ -98,7 +98,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 - riak package removed along with `services.riak` module, due to lack of maintainer to update the package.
 
 - The `services.graphite.beacon` NixOS option, and the `python3.pkgs.graphite_beacon`
-  package, has been removed due to lack of upstream maintenance.
+  and `python3.pkgs.influxgraph` packages, have been removed due to lack of
+  upstream maintenance.
 
 - (Neo)Vim can not be configured with `configure.pathogen` anymore to reduce maintainance burden.
 Use `configure.packages` instead.
diff --git a/pkgs/development/python-modules/influxgraph/default.nix b/pkgs/development/python-modules/influxgraph/default.nix
deleted file mode 100644
index 7f24e1fd87e5..000000000000
--- a/pkgs/development/python-modules/influxgraph/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ lib, buildPythonPackage, fetchPypi, isPy3k
-, influxdb, graphite_api, python-memcached
-}:
-
-buildPythonPackage rec {
-  pname = "influxgraph";
-  version = "1.5.0";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0l33sfwdh4bfprmzp2kx0d9098g6yxbnhyyx9qr3kzczpm0jg9vy";
-  };
-
-  propagatedBuildInputs = [ influxdb graphite_api python-memcached ];
-
-  passthru.moduleName = "influxgraph.InfluxDBFinder";
-
-  meta = with lib; {
-    description = "InfluxDB storage plugin for Graphite-API";
-    homepage = "https://github.com/InfluxGraph/influxgraph";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ basvandijk ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 941ecc82c7bb..90e0b066047f 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -88,6 +88,7 @@ mapAliases ({
   hyperkitty = throw "Please use pkgs.mailmanPackages.hyperkitty"; # added 2022-04-29
   IMAPClient = imapclient; # added 2021-10-28
   ipaddress = throw "ipaddress has been removed because it is no longer required since python 2.7."; # added 2022-05-30
+  influxgraph = throw "influxgraph has been removed because it is no longer maintained"; # added 2022-07-10
   jupyter_client = jupyter-client; # added 2021-10-15
   Keras = keras; # added 2021-11-25
   lammps-cython = throw "lammps-cython no longer builds and is unmaintained"; # added 2021-07-04
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 18b543d73f1c..ce2da3d990b6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4276,8 +4276,6 @@ in {
 
   influxdb-client = callPackage ../development/python-modules/influxdb-client { };
 
-  influxgraph = callPackage ../development/python-modules/influxgraph { };
-
   inform = callPackage ../development/python-modules/inform { };
 
   iniconfig = callPackage ../development/python-modules/iniconfig { };
