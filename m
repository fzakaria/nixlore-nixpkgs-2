From: "D Anzorge" <d.anzorge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.ebooklib: init at 0.17.1
Date: Thu, 23 Dec 2021 22:55:58 +0000
Message-ID: <151923.patch.14bb3529bb5b@nixpkgs.nixlore.dev>
In-Reply-To: <151923@nixpkgs.nixlore.dev>
References: <151923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151923/commits/14bb3529bb5bd6bb7a4af6f5a5c62f31ade46005
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ebooklib/default.nix       | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/ebooklib/default.nix

diff --git a/pkgs/development/python-modules/ebooklib/default.nix b/pkgs/development/python-modules/ebooklib/default.nix
new file mode 100644
index 000000000000..e6cb92f03626
--- /dev/null
+++ b/pkgs/development/python-modules/ebooklib/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, stdenv
+, buildPythonPackage
+, fetchPypi
+, lxml
+, six
+}:
+buildPythonPackage rec {
+  pname = "ebooklib";
+  version = "0.17.1";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "EbookLib";
+    sha256 = "sha256-/iPiLCgFAZbGjbPnsTsle/OUJtknyzlcbyzBOsETJ/E=";
+  };
+
+  propagatedBuildInputs = [ lxml six ];
+
+  pythonImportsCheck = [ "ebooklib" ];
+
+  meta = with lib; {
+    description = "A library for handling EPUB and Kindle files";
+    homepage = "https://github.com/aerkalov/ebooklib";
+    license = licenses.agpl3Plus;
+    maintainers = with maintainers; [ DeeUnderscore ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7abe843bf111..fb515b6e4047 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2838,6 +2838,8 @@ self: super: with self; {
 
   ebaysdk = callPackage ../development/python-modules/ebaysdk { };
 
+  ebooklib = callPackage ../development/python-modules/ebooklib { };
+
   ec2instanceconnectcli = callPackage ../tools/virtualization/ec2instanceconnectcli { };
 
   eccodes = toPythonModule (pkgs.eccodes.override {
