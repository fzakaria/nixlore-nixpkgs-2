From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/46] pytsk3: init at 20230125
Date: Mon, 15 May 2023 13:31:33 +0000
Message-ID: <232046.patch.ab28b7ce5237@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/ab28b7ce5237f06548a1aecd2079ef57e422d7da
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytsk3/default.nix         | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytsk3/default.nix

diff --git a/pkgs/development/python-modules/pytsk3/default.nix b/pkgs/development/python-modules/pytsk3/default.nix
new file mode 100644
index 000000000000..b58f9fa9a23d
--- /dev/null
+++ b/pkgs/development/python-modules/pytsk3/default.nix
@@ -0,0 +1,23 @@
+{ buildPythonPackage, fetchPypi, lib }:
+
+buildPythonPackage rec {
+  pname = "pytsk3";
+
+  version = "20230125";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-RAaohJCvzGSc1Eqj6L1eiwdngiwXxQz2xomPu5YFrEI=";
+  };
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Python bindings for the sleuthkit (http://www.sleuthkit.org/)";
+    downloadPage = "https://github.com/py4n6/pytsk/releases";
+    homepage = "https://github.com/py4n6/pytsk/";
+    license = licenses.asl20;
+    maintainers = [ maintainers.jayrovacsek ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c7580a6f2a23..72f382274432 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8120,6 +8120,8 @@ self: super: with self; {
 
   pxml = callPackage ../development/python-modules/pxml { };
 
+  pytsk3 = callPackage ../development/python-modules/pytsk3 { };
+
   py-air-control = callPackage ../development/python-modules/py-air-control { };
 
   py-air-control-exporter = callPackage ../development/python-modules/py-air-control-exporter { };
