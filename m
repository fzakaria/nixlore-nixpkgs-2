From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] oslo-utils: init at 4.4.0
Date: Sat, 29 Aug 2020 17:39:19 +0000
Message-ID: <96624.patch.ab86760cc8ac@nixpkgs.nixlore.dev>
In-Reply-To: <96624@nixpkgs.nixlore.dev>
References: <96624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96624/commits/ab86760cc8ace4dcb364c3bdf65b9c1c3cb4b4a6
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/oslo-utils/default.nix     | 67 +++++++++++++++++++
 .../tox-pass-system-pythonpath.patch          | 11 +++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 80 insertions(+)
 create mode 100644 pkgs/development/python-modules/oslo-utils/default.nix
 create mode 100644 pkgs/development/python-modules/oslo-utils/tox-pass-system-pythonpath.patch

diff --git a/pkgs/development/python-modules/oslo-utils/default.nix b/pkgs/development/python-modules/oslo-utils/default.nix
new file mode 100644
index 000000000000..803fb13c7a00
--- /dev/null
+++ b/pkgs/development/python-modules/oslo-utils/default.nix
@@ -0,0 +1,67 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, debtcollector
+, iso8601
+, netaddr
+, netifaces
+, oslo-i18n
+, packaging
+, pbr
+, pytz
+
+, bandit
+}:
+let
+  bandit_1_5_1 = bandit.overrideAttrs (old: {
+    version = "1.5.1";
+    name = "bandit-1.5.1";
+    src = fetchPypi {
+      pname = "bandit";
+      version = "1.5.1";
+      sha256 = "0k5sd4xgd6lp2ap1vd8nk5fabcdyw62cf9fmj791n7nyx77zl4wl";
+    };
+  });
+in
+buildPythonPackage rec {
+  pname = "oslo-utils";
+  version = "4.4.0";
+
+  src = fetchPypi {
+    pname = "oslo.utils";
+    inherit version;
+    sha256 = "1yw4jaqnqvmmxvvd9ifsywhy41gaf4lcimgla5ygbpniwfqf20qn";
+  };
+
+  patches = [ ./tox-pass-system-pythonpath.patch ];
+
+  propagatedBuildInputs = [
+    debtcollector
+    iso8601
+    netaddr
+    netifaces
+    oslo-i18n
+    packaging
+    pbr
+    pytz
+  ];
+
+  checkInputs = [
+    bandit_1_5_1
+  ];
+
+  # Circular dependencies on oslo-config, see https://bugs.launchpad.net/oslo.config/+bug/1893978
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Oslo Utility library";
+    license = licenses.asl20;
+    longDescription = ''
+      The oslo.utils library provides support for common utility type
+      functions, such as encoding, exception handling, string manipulation,
+      and time handling.
+    '';
+    maintainers = with maintainers; [ shamilton ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/development/python-modules/oslo-utils/tox-pass-system-pythonpath.patch b/pkgs/development/python-modules/oslo-utils/tox-pass-system-pythonpath.patch
new file mode 100644
index 000000000000..cc2cb80e1a5b
--- /dev/null
+++ b/pkgs/development/python-modules/oslo-utils/tox-pass-system-pythonpath.patch
@@ -0,0 +1,11 @@
+diff -ur a/tox.ini b/tox.ini
+--- a/tox.ini	2020-09-02 15:25:55.642778420 +0200
++++ b/tox.ini	2020-09-02 15:26:37.941018870 +0200
+@@ -5,6 +5,7 @@
+ ignore_basepython_conflict = true
+ 
+ [testenv]
++passenv = PYTHONPATH
+ basepython = python3
+ whitelist_externals =
+   find
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 43a19dbb5a46..d944775d180d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4146,6 +4146,8 @@ in {
 
   oslo-serialization = callPackage ../development/python-modules/oslo-serialization { };
 
+  oslo-utils = callPackage ../development/python-modules/oslo-utils { };
+
   osmnx = callPackage ../development/python-modules/osmnx { };
 
   osmpythontools = callPackage ../development/python-modules/osmpythontools { };
