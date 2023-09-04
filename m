From: "Maksym Balatsko" <maksym.balatsko-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gcsa: init at 2.1.0
Date: Mon, 04 Sep 2023 10:15:00 +0000
Message-ID: <253242.patch.3774c19728cc@nixpkgs.nixlore.dev>
In-Reply-To: <253242@nixpkgs.nixlore.dev>
References: <253242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253242/commits/3774c19728cced8c811ddecd3f77f9d94dfe5963
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gcsa/default.nix           | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/gcsa/default.nix

diff --git a/pkgs/development/python-modules/gcsa/default.nix b/pkgs/development/python-modules/gcsa/default.nix
new file mode 100644
index 0000000000000..9dd8b51fd31d2
--- /dev/null
+++ b/pkgs/development/python-modules/gcsa/default.nix
@@ -0,0 +1,46 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, pytestCheckHook
+, pyfakefs
+, tzlocal
+, google-api-python-client
+, google-auth-httplib2
+, google-auth-oauthlib
+, python-dateutil
+, beautiful-date
+}:
+
+buildPythonPackage rec {
+  pname = "gcsa";
+  version = "2.1.0";
+  format = "setuptools";
+  disable = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "kuzmoyev";
+    repo = "google-calendar-simple-api";
+    rev = "v${version}";
+    hash = "sha256-Ye8mQSzgaEZx0vUpt5xiMrJTFh2AmSB7ZZlKaEj/YpM=";
+  };
+
+  propagatedBuildInputs = [
+    tzlocal
+    google-api-python-client
+    google-auth-httplib2
+    google-auth-oauthlib
+    python-dateutil
+    beautiful-date
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook pyfakefs ];
+  pythonImportsCheck = [ "gcsa" ];
+
+  meta = with lib; {
+    description = "Pythonic wrapper for the Google Calendar API";
+    homepage = "https://github.com/kuzmoyev/google-calendar-simple-api";
+    license = licenses.mit;
+    maintainers = with maintainers; [ mbalatsko ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 88312ac297675..c96b57a2b04cf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4175,6 +4175,8 @@ self: super: with self; {
 
   gcs-oauth2-boto-plugin = callPackage ../development/python-modules/gcs-oauth2-boto-plugin { };
 
+  gcsa = callPackage ../development/python-modules/gcsa { };
+
   gcsfs = callPackage ../development/python-modules/gcsfs { };
 
   gdal = toPythonModule (pkgs.gdal.override { python3 = python; });
