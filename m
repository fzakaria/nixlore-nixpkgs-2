From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/46] ocamlPackages.happy-eyeballs: init at 0.3.0
Date: Thu, 24 Mar 2022 17:37:01 +0000
Message-ID: <165661.patch.f4363c0c5702@nixpkgs.nixlore.dev>
In-Reply-To: <165661@nixpkgs.nixlore.dev>
References: <165661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165661/commits/f4363c0c5702c9d7c7dad9f70cc20093623893d0
X-GitHub-Login: StridBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/happy-eyeballs/default.nix  | 30 +++++++++++++
 .../ocaml-modules/happy-eyeballs/lwt.nix      | 30 +++++++++++++
 .../ocaml-modules/happy-eyeballs/mirage.nix   | 42 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  6 +++
 4 files changed, 108 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/happy-eyeballs/default.nix
 create mode 100644 pkgs/development/ocaml-modules/happy-eyeballs/lwt.nix
 create mode 100644 pkgs/development/ocaml-modules/happy-eyeballs/mirage.nix

diff --git a/pkgs/development/ocaml-modules/happy-eyeballs/default.nix b/pkgs/development/ocaml-modules/happy-eyeballs/default.nix
new file mode 100644
index 000000000000..1e1ded5e0ec9
--- /dev/null
+++ b/pkgs/development/ocaml-modules/happy-eyeballs/default.nix
@@ -0,0 +1,30 @@
+{ lib, fetchurl, buildDunePackage
+, duration, domain-name, ipaddr, fmt, logs
+}:
+
+buildDunePackage rec {
+  pname = "happy-eyeballs";
+  version = "0.3.0";
+
+  src = fetchurl {
+    url = "https://github.com/roburio/happy-eyeballs/releases/download/v${version}/happy-eyeballs-${version}.tbz";
+    sha256 = "17mnid1gvq1ml1zmqzn0m6jmrqw4kqdrjqrdsrphl5kxxyhs03m6";
+  };
+  minimumOCamlVersion = "4.08";
+
+  strictDeps = true;
+
+  buildInputs = [
+    duration domain-name ipaddr fmt logs
+  ];
+
+  doCheck = true;
+
+  meta = {
+    homepage = "https://github.com/roburio/happy-eyeballs";
+    description = "Connecting to a remote host via IP version 4 or 6";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ ulrikstrid ];
+  };
+}
+
diff --git a/pkgs/development/ocaml-modules/happy-eyeballs/lwt.nix b/pkgs/development/ocaml-modules/happy-eyeballs/lwt.nix
new file mode 100644
index 000000000000..1b424372e6ab
--- /dev/null
+++ b/pkgs/development/ocaml-modules/happy-eyeballs/lwt.nix
@@ -0,0 +1,30 @@
+{ lib, buildDunePackage
+, happy-eyeballs, cmdliner, duration, dns-client
+, domain-name, ipaddr, fmt, logs, lwt, mtime
+}:
+
+buildDunePackage {
+  pname = "happy-eyeballs-lwt";
+
+  inherit (happy-eyeballs) src version;
+
+  minimumOCamlVersion = "4.08";
+
+  strictDeps = true;
+
+  buildInputs = [
+    happy-eyeballs
+    cmdliner
+    duration
+    dns-client
+    domain-name
+    ipaddr
+    fmt
+    logs
+    lwt
+    mtime
+  ];
+  doCheck = false;
+
+  meta = happy-eyeballs.meta;
+}
diff --git a/pkgs/development/ocaml-modules/happy-eyeballs/mirage.nix b/pkgs/development/ocaml-modules/happy-eyeballs/mirage.nix
new file mode 100644
index 000000000000..9c8b3c06fa4a
--- /dev/null
+++ b/pkgs/development/ocaml-modules/happy-eyeballs/mirage.nix
@@ -0,0 +1,42 @@
+{ lib, buildDunePackage
+, happy-eyeballs
+, duration
+, dns-client
+, domain-name
+, ipaddr
+, fmt
+, logs
+, lwt
+, mirage-clock
+, mirage-random
+, mirage-time
+, tcpip
+}:
+
+buildDunePackage {
+  pname = "happy-eyeballs-mirage";
+
+  inherit (happy-eyeballs) src version;
+
+  minimumOCamlVersion = "4.08";
+
+  strictDeps = true;
+
+  propagatedBuildInputs = [
+    happy-eyeballs
+    duration
+    dns-client
+    domain-name
+    ipaddr
+    fmt
+    logs
+    lwt
+    mirage-clock
+    mirage-random
+    mirage-time
+    tcpip
+  ];
+  doCheck = false;
+
+  meta = happy-eyeballs.meta;
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index b3a94a5114b2..4294a93da739 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -510,6 +510,12 @@ let
 
     hashcons = callPackage ../development/ocaml-modules/hashcons { };
 
+    happy-eyeballs = callPackage ../development/ocaml-modules/happy-eyeballs { };
+
+    happy-eyeballs-lwt = callPackage ../development/ocaml-modules/happy-eyeballs/lwt.nix { };
+
+    happy-eyeballs-mirage = callPackage ../development/ocaml-modules/happy-eyeballs/mirage.nix { };
+
     herelib = callPackage ../development/ocaml-modules/herelib { };
 
     hidapi = callPackage ../development/ocaml-modules/hidapi { };
