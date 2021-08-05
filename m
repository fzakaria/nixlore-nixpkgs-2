From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.time-maschine: init at 2.3.1
Date: Thu, 05 Aug 2021 09:57:16 +0000
Message-ID: <132762.patch.df9ac927d498@nixpkgs.nixlore.dev>
In-Reply-To: <132762@nixpkgs.nixlore.dev>
References: <132762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132762/commits/df9ac927d4989e9608de569f64c2745f948141aa
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/time-machine/default.nix   | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/time-machine/default.nix

diff --git a/pkgs/development/python-modules/time-machine/default.nix b/pkgs/development/python-modules/time-machine/default.nix
new file mode 100644
index 000000000000..9f899d518cea
--- /dev/null
+++ b/pkgs/development/python-modules/time-machine/default.nix
@@ -0,0 +1,44 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pytestCheckHook
+, python-dateutil
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "time-machine";
+  version = "2.3.1";
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "adamchainz";
+    repo = pname;
+    rev = version;
+    sha256 = "1flim8xaa7qglh2b39cf57i8g0kg0707pw3mdkrgh0xjn27bv9bi";
+  };
+
+  propagatedBuildInputs = [
+    python-dateutil
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # Those tests have issues in the sandbox
+    "test_destination_datetime_tzinfo_zoneinfo"
+    "test_destination_datetime_tzinfo_zoneinfo_nested"
+    "test_move_to_datetime_with_tzinfo_zoneinfo"
+  ];
+
+  pythonImportsCheck = [ "time_machine" ];
+
+  meta = with lib; {
+    description = "Python module to travel through time in tests";
+    homepage = "https://github.com/adamchainz/time-machine";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 65ecac948353..0b1688948109 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8675,6 +8675,8 @@ in {
 
   tilestache = callPackage ../development/python-modules/tilestache { };
 
+  time-machine = callPackage ../development/python-modules/time-machine { };
+
   timeago = callPackage ../development/python-modules/timeago { };
 
   timelib = callPackage ../development/python-modules/timelib { };
