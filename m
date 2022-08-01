From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/68] ocamlPackages.happy-eyeballs: 0.1.3 -> 0.3.0 ocamlPackages.happy-eyeballs-lwt: init at 0.3.0 ocamlPackages.happy-eyeballs-mirage: init at 0.3.0
Date: Mon, 01 Aug 2022 01:26:23 +0000
Message-ID: <184394.patch.67c260eb6024@nixpkgs.nixlore.dev>
In-Reply-To: <184394@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394/commits/67c260eb60246d08a0700f00edb1b2c71c169087
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/happy-eyeballs/default.nix  |  4 +--
 .../ocaml-modules/happy-eyeballs/lwt.nix      | 35 ++++++++++++++++++
 .../ocaml-modules/happy-eyeballs/mirage.nix   | 36 +++++++++++++++++++
 3 files changed, 73 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/ocaml-modules/happy-eyeballs/lwt.nix
 create mode 100644 pkgs/development/ocaml-modules/happy-eyeballs/mirage.nix

diff --git a/pkgs/development/ocaml-modules/happy-eyeballs/default.nix b/pkgs/development/ocaml-modules/happy-eyeballs/default.nix
index dcd6c433d77d..2307e2bd451f 100644
--- a/pkgs/development/ocaml-modules/happy-eyeballs/default.nix
+++ b/pkgs/development/ocaml-modules/happy-eyeballs/default.nix
@@ -4,13 +4,13 @@
 
 buildDunePackage rec {
   pname = "happy-eyeballs";
-  version = "0.1.3";
+  version = "0.3.0";
 
   minimalOCamlVersion = "4.08";
 
   src = fetchurl {
     url = "https://github.com/roburio/happy-eyeballs/releases/download/v${version}/happy-eyeballs-${version}.tbz";
-    sha256 = "sha256:0ns1bxcmx0rkq4am6vl2aargdzkfhria8sfmgnh8dgzvvj93cc1c";
+    sha256 = "sha256:17mnid1gvq1ml1zmqzn0m6jmrqw4kqdrjqrdsrphl5kxxyhs03m6";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/happy-eyeballs/lwt.nix b/pkgs/development/ocaml-modules/happy-eyeballs/lwt.nix
new file mode 100644
index 000000000000..bde0eb8f7e8c
--- /dev/null
+++ b/pkgs/development/ocaml-modules/happy-eyeballs/lwt.nix
@@ -0,0 +1,35 @@
+{ lib, buildDunePackage, fetchurl
+, domain-name, duration, fmt, ipaddr, logs, mtime, cmdliner_1_1, dns-client
+, happy-eyeballs
+}:
+
+
+buildDunePackage rec {
+  pname = "happy-eyeballs-lwt";
+
+  minimalOCamlVersion = "4.08";
+  inherit (happy-eyeballs) version src ;
+
+  useDune2 = true;
+
+  propagatedBuildInputs = [
+    happy-eyeballs
+    cmdliner_1_1
+    domain-name
+    duration
+    fmt
+    ipaddr
+    logs
+    dns-client
+    mtime
+  ];
+
+
+  meta = {
+    description = "Connecting to a remote host via IP version 4 or 6 using Lwt_unix";
+    homepage = "https://github.com/roburio/happy-eyeballs";
+    license = lib.licenses.isc;
+    maintainers = [ lib.maintainers.vbgl ];
+  };
+
+}
diff --git a/pkgs/development/ocaml-modules/happy-eyeballs/mirage.nix b/pkgs/development/ocaml-modules/happy-eyeballs/mirage.nix
new file mode 100644
index 000000000000..50d457f3b687
--- /dev/null
+++ b/pkgs/development/ocaml-modules/happy-eyeballs/mirage.nix
@@ -0,0 +1,36 @@
+{ lib, buildDunePackage, happy-eyeballs, duration, dns-client, domain-name
+, ipaddr, fmt, logs, lwt, mirage-clock, tcpip, mirage-random, mirage-time}:
+
+
+buildDunePackage rec {
+  pname = "happy-eyeballs-mirage";
+
+  minimalOCamlVersion = "4.08";
+  inherit (happy-eyeballs) version src ;
+
+  useDune2 = true;
+
+  propagatedBuildInputs = [
+    happy-eyeballs
+    domain-name
+    duration
+    fmt
+    ipaddr
+    logs
+    dns-client
+    mirage-clock
+    mirage-random
+    mirage-time
+    tcpip
+    lwt
+  ];
+
+
+  meta = {
+    description = "Connecting to a remote host via IP version 4 or 6 using Mirage";
+    homepage = "https://github.com/roburio/happy-eyeballs";
+    license = lib.licenses.isc;
+    maintainers = [ lib.maintainers.vbgl ];
+  };
+
+}
