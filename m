From: "obadz" <obadz-git@obadz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.notify-run: init at 0.0.15
Date: Sun, 01 Jan 2023 12:07:13 +0000
Message-ID: <208611.patch.d2b722ce5dc4@nixpkgs.nixlore.dev>
In-Reply-To: <208611@nixpkgs.nixlore.dev>
References: <208611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208611/commits/d2b722ce5dc48b23f6c99e8fac452bee1f81d3b7
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/notify-run/default.nix     | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/notify-run/default.nix

diff --git a/pkgs/development/python-modules/notify-run/default.nix b/pkgs/development/python-modules/notify-run/default.nix
new file mode 100644
index 000000000000..026ec697ee54
--- /dev/null
+++ b/pkgs/development/python-modules/notify-run/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pyqrcode
+, requests
+, simplejson
+}:
+
+buildPythonPackage rec {
+  pname = "notify-run";
+  version = "0.0.15";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-OjNBb01dzkcOwMC4WNxayyC26nRCmTCnRS+OI+nLc6Q=";
+  };
+
+  nativeBuildInputs = [ ];
+
+  checkInputs = [ ];
+
+  propagatedBuildInputs = [ pyqrcode requests simplejson ];
+
+  doCheck = false; # Depends on the entire machine learning world for no good reason
+
+  meta = with lib; {
+    description = "notify.run lets you send notifications to your own phone or desktop with minimal fuss";
+    homepage = "https://notify.run/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9cf195fda325..f722d64b3ce0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6329,6 +6329,8 @@ self: super: with self; {
 
   notify-py = callPackage ../development/python-modules/notify-py { };
 
+  notify-run = callPackage ../development/python-modules/notify-run { };
+
   notify2 = callPackage ../development/python-modules/notify2 { };
 
   notion-client = callPackage ../development/python-modules/notion-client { };
