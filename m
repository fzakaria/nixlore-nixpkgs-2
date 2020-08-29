From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] oslo-i18n: init at 5.0.0
Date: Sat, 29 Aug 2020 17:39:17 +0000
Message-ID: <96624.patch.7a8a060de60d@nixpkgs.nixlore.dev>
In-Reply-To: <96624@nixpkgs.nixlore.dev>
References: <96624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96624/commits/7a8a060de60dfa27ee7663df7429bdda49765f0b
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/oslo-i18n/default.nix      | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/oslo-i18n/default.nix

diff --git a/pkgs/development/python-modules/oslo-i18n/default.nix b/pkgs/development/python-modules/oslo-i18n/default.nix
new file mode 100644
index 000000000000..95d56587b8a0
--- /dev/null
+++ b/pkgs/development/python-modules/oslo-i18n/default.nix
@@ -0,0 +1,49 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pbr
+, six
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
+  pname = "oslo-i18n";
+  version = "5.0.0";
+
+  src = fetchPypi {
+    pname = "oslo.i18n";
+    inherit version;
+    sha256 = "11v8zkqk8v19b8jj8ij0xmz2dp2369jyc1zlz1qsqx1sqwzaww9f";
+  };
+
+  patches = [ ./tox-pass-system-pythonpath.patch ];
+
+  propagatedBuildInputs = [
+    pbr
+    six
+  ];
+  checkInputs = [
+    bandit_1_5_1
+  ];
+
+  # Circular dependencies on oslo-config, see https://bugs.launchpad.net/oslo.config/+bug/1893978
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Openstack internationalization and translation library";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ shamilton ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e078c0e6b654..d44342787b3a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4142,6 +4142,8 @@ in {
 
   oslo-config = callPackage ../development/python-modules/oslo-config { };
 
+  oslo-i18n = disabledIf (pythonOlder "3.6") (callPackage ../development/python-modules/oslo-i18n { });
+
   osmnx = callPackage ../development/python-modules/osmnx { };
 
   osmpythontools = callPackage ../development/python-modules/osmpythontools { };
