From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.torf: init at 3.1.3
Date: Fri, 07 May 2021 06:35:26 +0000
Message-ID: <121989.patch.6ed637dd6d75@nixpkgs.nixlore.dev>
In-Reply-To: <121989@nixpkgs.nixlore.dev>
References: <121989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121989/commits/6ed637dd6d7579ca6cbc3b64bb00c2d93e616da9
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torf/default.nix           | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/torf/default.nix

diff --git a/pkgs/development/python-modules/torf/default.nix b/pkgs/development/python-modules/torf/default.nix
new file mode 100644
index 000000000000..dc7eebe9e6d5
--- /dev/null
+++ b/pkgs/development/python-modules/torf/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, lib, fetchFromGitHub, buildPythonPackage, pythonOlder, flatbencode
+, pytest }:
+
+buildPythonPackage rec {
+  pname = "torf";
+  version = "3.1.3";
+
+  src = fetchFromGitHub {
+    owner = "rndusr";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0l9j45parz13xgsl40bf58zib0js6fs22fssx6x457q6drw7a2zg";
+  };
+
+  propagatedBuildInputs = [ flatbencode ];
+  checkInputs = [ pytest ];
+
+  disabled = pythonOlder "3.6";
+
+  meta = with lib; {
+    description =
+      "Python module to create, parse and edit torrent files and magnet links";
+    homepage = "https://github.com/rndusr/torf";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ synthetica ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c1b61e2f2146..07c09c407131 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8119,6 +8119,8 @@ in {
 
   torchvision = callPackage ../development/python-modules/torchvision { };
 
+  torf = callPackage ../development/python-modules/torf { };
+
   tornado = callPackage ../development/python-modules/tornado { };
 
   # Used by circus and grab-site, 2020-08-29
