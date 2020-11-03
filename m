From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/37] treewide: further convert propagatedBuildInputs to requiredPythonModules
Date: Tue, 03 Nov 2020 11:05:42 +0000
Message-ID: <102613.patch.1a9747c1d67b@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613/commits/1a9747c1d67b6fae316986eed7c48bf7e9927bd3
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/mate/mate-tweak/default.nix                       | 2 +-
 .../python-modules/azure-synapse-artifacts/default.nix          | 2 +-
 pkgs/development/python-modules/genshi/default.nix              | 2 +-
 pkgs/development/python-modules/pandas-datareader/default.nix   | 2 +-
 pkgs/development/python-modules/pyserial-asyncio/default.nix    | 2 +-
 pkgs/development/python-modules/pytest-timeout/default.nix      | 2 +-
 6 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/desktops/mate/mate-tweak/default.nix b/pkgs/desktops/mate/mate-tweak/default.nix
index 9609d832f6b1..ccfc2213eb96 100644
--- a/pkgs/desktops/mate/mate-tweak/default.nix
+++ b/pkgs/desktops/mate/mate-tweak/default.nix
@@ -41,7 +41,7 @@ python3Packages.buildPythonApplication rec {
     mate.mate-session-manager
   ];
 
-  propagatedBuildInputs = with python3Packages; [
+  requiredPythonModules = with python3Packages; [
     distro
     pygobject3
     psutil
diff --git a/pkgs/development/python-modules/azure-synapse-artifacts/default.nix b/pkgs/development/python-modules/azure-synapse-artifacts/default.nix
index 85ec70f704c7..10dd0250c0d0 100644
--- a/pkgs/development/python-modules/azure-synapse-artifacts/default.nix
+++ b/pkgs/development/python-modules/azure-synapse-artifacts/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     sha256 = "0p43zmw96fh3wp75phf3fcqdfb36adqvxfc945yfda6fi555nw1a";
   };
 
-  propagatedBuildInputs = [
+  requiredPythonModules = [
     azure-common
     azure-core
     msrest
diff --git a/pkgs/development/python-modules/genshi/default.nix b/pkgs/development/python-modules/genshi/default.nix
index a0033eb658b1..62c838990f1e 100644
--- a/pkgs/development/python-modules/genshi/default.nix
+++ b/pkgs/development/python-modules/genshi/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   # FAIL: test_sanitize_remove_src_javascript (genshi.filters.tests.html.HTMLSanitizerTestCase)
   doCheck = false;
 
-  propagatedBuildInputs = [
+  requiredPythonModules = [
     setuptools six
   ];
 
diff --git a/pkgs/development/python-modules/pandas-datareader/default.nix b/pkgs/development/python-modules/pandas-datareader/default.nix
index 92adfb9d3f16..fcf1306dc3c7 100644
--- a/pkgs/development/python-modules/pandas-datareader/default.nix
+++ b/pkgs/development/python-modules/pandas-datareader/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
   doCheck = false;
   pythonImportsCheck = [ "pandas_datareader" ];
 
-  propagatedBuildInputs = [ pandas lxml requests ];
+  requiredPythonModules = [ pandas lxml requests ];
 
   meta = with stdenv.lib; {
     description = "Up to date remote data access for pandas, works for multiple versions of pandas";
diff --git a/pkgs/development/python-modules/pyserial-asyncio/default.nix b/pkgs/development/python-modules/pyserial-asyncio/default.nix
index cf90275cd19c..61868d29a3aa 100644
--- a/pkgs/development/python-modules/pyserial-asyncio/default.nix
+++ b/pkgs/development/python-modules/pyserial-asyncio/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage rec {
     sha256 = "1vlsb0d03krxlj7vpvyhpinnyxyy8s3lk5rs8ba2932dhyl7f1n4";
   };
 
-  propagatedBuildInputs = [ pyserial ];
+  requiredPythonModules = [ pyserial ];
 
   meta = with stdenv.lib; {
     description = "asyncio extension package for pyserial";
diff --git a/pkgs/development/python-modules/pytest-timeout/default.nix b/pkgs/development/python-modules/pytest-timeout/default.nix
index 6bf3483d40f9..d2a076bf97ec 100644
--- a/pkgs/development/python-modules/pytest-timeout/default.nix
+++ b/pkgs/development/python-modules/pytest-timeout/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     sha256 = "0xnsigs0kmpq1za0d4i522sp3f71x5bgpdh3ski0rs74yqy13cr0";
   };
 
-  propagatedBuildInputs = [ pytest ];
+  requiredPythonModules = [ pytest ];
 
   checkInputs = [ pytestCheckHook pexpect pytestcov ];
 
