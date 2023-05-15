From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/46] dtfabric: init at 20221218
Date: Mon, 15 May 2023 13:30:59 +0000
Message-ID: <232046.patch.af7b46854440@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/af7b468544409871283d7cc731f2f1c7e0d924a2
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dtfabric/default.nix       | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/dtfabric/default.nix

diff --git a/pkgs/development/python-modules/dtfabric/default.nix b/pkgs/development/python-modules/dtfabric/default.nix
new file mode 100644
index 000000000000..485fd85ddb0b
--- /dev/null
+++ b/pkgs/development/python-modules/dtfabric/default.nix
@@ -0,0 +1,25 @@
+{ buildPythonPackage, fetchPypi, lib, pyyaml, mock }:
+
+buildPythonPackage rec {
+  pname = "dtfabric";
+
+  version = "20221218";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-E4HOdIBj0Mcy/PNDStwXmsjwW3WpZJYmFDDWvRaTPlU=";
+  };
+
+  nativeCheckInputs = [ mock ];
+
+  propagatedBuildInputs = [ pyyaml ];
+
+  meta = with lib; {
+    description = "dtFabric, or data type fabric, is a project to manage data types and structures, as used in the libyal projects";
+    downloadPage = "https://github.com/libyal/dtfabric/releases";
+    homepage = "https://github.com/libyal/dtfabric/";
+    license = licenses.asl20;
+    maintainers = [ maintainers.jayrovacsek ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fcff38b98cd5..a2250b002350 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3001,6 +3001,8 @@ self: super: with self; {
 
   dtlssocket = callPackage ../development/python-modules/dtlssocket { };
 
+  dtfabric = callPackage ../development/python-modules/dtfabric { };
+
   dtschema = callPackage ../development/python-modules/dtschema { };
 
   ducc0 = callPackage ../development/python-modules/ducc0 { };
