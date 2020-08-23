From: "Yevhen Shymotyuk" <fly1ngdream@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.userpath: init at 1.4.1
Date: Sun, 23 Aug 2020 20:15:22 +0000
Message-ID: <96114.patch.6b8b5c97e802@nixpkgs.nixlore.dev>
In-Reply-To: <96114@nixpkgs.nixlore.dev>
References: <96114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96114/commits/6b8b5c97e80238baecd47ff04fb326c533d8e567
X-GitHub-Login: yshym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/userpath/default.nix       | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/userpath/default.nix

diff --git a/pkgs/development/python-modules/userpath/default.nix b/pkgs/development/python-modules/userpath/default.nix
new file mode 100644
index 000000000000..19171dc7a3b0
--- /dev/null
+++ b/pkgs/development/python-modules/userpath/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, click
+, distro
+, tox
+, pytest
+, coverage
+}:
+
+buildPythonPackage rec {
+  pname = "userpath";
+  version = "1.4.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256="0mfjmvx286z1dmnrc7bm65x8gj8qrmkcyagl0vf5ywfq0bm48591";
+  };
+
+  propagatedBuildInputs = [ click distro ];
+
+  checkInputs = [ tox pytest coverage ];
+
+  # We should skip tox dependencies installation to run tests but
+  # tox doesn't have such an option yet (https://github.com/tox-dev/tox/issues/410)
+  doCheck = false;
+
+  checkPhase = ''
+    tox
+  '';
+
+  meta = with lib; {
+    description = "Cross-platform tool for adding locations to the user PATH";
+    homepage = "https://github.com/ofek/userpath";
+    license = [ licenses.asl20 licenses.mit ];
+    maintainers = with maintainers; [ yevhenshymotiuk ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6c1c8f928795..92a90d4682b0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7824,6 +7824,8 @@ in {
 
   rxv     = callPackage ../development/python-modules/rxv     { };
 
+  userpath = callPackage ../development/python-modules/userpath { };
+
 });
 
 in fix' (extends overrides packages)
