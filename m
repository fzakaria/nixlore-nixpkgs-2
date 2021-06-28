From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py17track: init at 3.2.1
Date: Mon, 28 Jun 2021 22:13:28 +0000
Message-ID: <128564.patch.6b1254e7d05d@nixpkgs.nixlore.dev>
In-Reply-To: <128564@nixpkgs.nixlore.dev>
References: <128564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128564/commits/6b1254e7d05dfa3253aa4ee28041280c1adb5b33
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py17track/default.nix | 6 +++---
 pkgs/servers/home-assistant/default.nix               | 1 +
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/py17track/default.nix b/pkgs/development/python-modules/py17track/default.nix
index 2c7dc8e52eaf..90c1a942e2a6 100644
--- a/pkgs/development/python-modules/py17track/default.nix
+++ b/pkgs/development/python-modules/py17track/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "py17track";
-  version = "3.3.0";
+  version = "3.2.1";
   format = "pyproject";
   disabled = pythonOlder "3.6";
 
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "bachya";
     repo = pname;
     rev = version;
-    sha256 = "1rnq9ybzj2l3699mjyplc29mxla8fayh52x52cnsz21ixlfd9fky";
+    sha256 = "1dw71xcp4hz79rqs5khva11i4npy8b9l0hjk3schphdv8mml44s2";
   };
 
   nativeBuildInputs = [
@@ -44,7 +44,7 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace ">=19.3,<21.0" ">=19.3,<22.0"
+      --replace 'attrs = ">=19.3,<21.0"' 'attrs = ">=19.3"'
   '';
 
   # Ignore the examples directory as the files are prefixed with test_
diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index a3a2b07c149d..0962bef9af21 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -585,6 +585,7 @@ in with py.pkgs; buildPythonApplication rec {
     "sense"
     "sensor"
     "sentry"
+    "seventeentrack"
     "sharkiq"
     "shell_command"
     "shelly"
