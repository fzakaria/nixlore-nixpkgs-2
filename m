From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.wallbox: init at 0.4.4
Date: Thu, 03 Jun 2021 11:06:46 +0000
Message-ID: <125482.patch.1cc9ae3049cf@nixpkgs.nixlore.dev>
In-Reply-To: <125482@nixpkgs.nixlore.dev>
References: <125482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125482/commits/1cc9ae3049cf5201c5656d7ea3367926507f74f9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wallbox/default.nix        | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/wallbox/default.nix

diff --git a/pkgs/development/python-modules/wallbox/default.nix b/pkgs/development/python-modules/wallbox/default.nix
new file mode 100644
index 000000000000..a12ec43e966a
--- /dev/null
+++ b/pkgs/development/python-modules/wallbox/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, fetchFromGitHub
+, buildPythonPackage
+, simplejson
+, requests
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "wallbox";
+  version = "0.4.4";
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "cliviu74";
+    repo = pname;
+    rev = version;
+    sha256 = "1bj0aiszrszfrv897bhp9s7rdbjz2qqp881gc5yvzvwlmf903rvx";
+  };
+
+  propagatedBuildInputs = [
+    requests
+    simplejson
+  ];
+
+  # Project has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "wallbox" ];
+
+  meta = with lib; {
+    description = "Python Module interface for Wallbox EV chargers API";
+    homepage = "https://github.com/cliviu74/wallbox";
+    license = with licenses; [ asl20 ];
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e4e072dce936..1786941672fb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8854,6 +8854,8 @@ in {
 
   wakeonlan = callPackage ../development/python-modules/wakeonlan { };
 
+  wallbox = callPackage ../development/python-modules/wallbox { };
+
   Wand = callPackage ../development/python-modules/Wand { };
 
   warlock = callPackage ../development/python-modules/warlock { };
