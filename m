From: "Sergey Kazenyuk" <kazenyuk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] instaloader: init at 4.8.4
Date: Fri, 04 Feb 2022 14:19:22 +0000
Message-ID: <158127.patch.5677f501d798@nixpkgs.nixlore.dev>
In-Reply-To: <158127@nixpkgs.nixlore.dev>
References: <158127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158127/commits/5677f501d79879e0aa5d663ac6619924cf93a53d
X-GitHub-Login: nvmd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/instaloader/default.nix | 27 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 pkgs/top-level/python-packages.nix      |  2 ++
 3 files changed, 31 insertions(+)
 create mode 100644 pkgs/tools/misc/instaloader/default.nix

diff --git a/pkgs/tools/misc/instaloader/default.nix b/pkgs/tools/misc/instaloader/default.nix
new file mode 100644
index 000000000000..773f56850621
--- /dev/null
+++ b/pkgs/tools/misc/instaloader/default.nix
@@ -0,0 +1,27 @@
+{ lib, buildPythonPackage, fetchPypi, pythonOlder, requests }:
+
+buildPythonPackage rec {
+  pname = "instaloader";
+  version = "4.8.4";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "9615a12a5a01a8b6c9d99a2a047b21d81b341cfd77656b9261bda30ece0cd562";
+  };
+
+  disabled = pythonOlder "3.6";
+
+  propagatedBuildInputs = [ requests ];
+
+  # No tests implemented
+  doCheck = false;
+  pythonImportsCheck = [ "instaloader" ];
+
+  meta = with lib; {
+    description = "Download pictures (or videos) along with their captions and other metadata from Instagram";
+    homepage = "https://instaloader.github.io/";
+    changelog = "https://github.com/instaloader/instaloader/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ kazenyuk ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d836172adb87..e509dd9c36a0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17468,6 +17468,8 @@ with pkgs;
 
   iniparser = callPackage ../development/libraries/iniparser { };
 
+  instaloader = with python3Packages; toPythonApplication instaloader;
+
   intel-gmmlib = callPackage ../development/libraries/intel-gmmlib { };
 
   intel-media-driver = callPackage ../development/libraries/intel-media-driver { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 830695faf131..14809ff75701 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4001,6 +4001,8 @@ in {
 
   installer = callPackage ../development/python-modules/installer { };
 
+  instaloader = callPackage ../tools/misc/instaloader { };
+
   intake = callPackage ../development/python-modules/intake { };
 
   intake-parquet = callPackage ../development/python-modules/intake-parquet { };
