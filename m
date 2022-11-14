From: "Victor Azizi" <victor@lipsum.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.doq: init at 0.9.1
Date: Mon, 14 Nov 2022 09:31:21 +0000
Message-ID: <201155.patch.744d3304f75d@nixpkgs.nixlore.dev>
In-Reply-To: <201155@nixpkgs.nixlore.dev>
References: <201155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201155/commits/744d3304f75da0d5f269cde383c3ac00052d0844
X-GitHub-Login: v1kko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  7 ++++++
 .../python-modules/doq/default.nix            | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/doq/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e5cef2bf4fe9..d66facf1a034 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15843,4 +15843,11 @@
     github = "wuyoli";
     githubId = 104238274;
   };
+  v1kko = {
+    name = "Victor Azizi";
+    email = "nix@lipsum.eu";
+    github = "v1kko";
+    githubId = 1472570;
+    matrix = "@victor:matrix.lipsum.eu";
+  };
 }
diff --git a/pkgs/development/python-modules/doq/default.nix b/pkgs/development/python-modules/doq/default.nix
new file mode 100644
index 000000000000..459f8f721d61
--- /dev/null
+++ b/pkgs/development/python-modules/doq/default.nix
@@ -0,0 +1,22 @@
+{ lib, python3Packages }:
+
+with python3Packages;
+buildPythonPackage rec {
+  pname = "doq";
+  version = "0.9.1";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "baccc348ddf967c8bf32bfdf54da8326e1dc74f37865e2c176012ad0bc7eea1e";
+  };
+
+  propagatedBuildInputs = [ toml parso jinja2 ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/heavenshell/py-doq";
+    description = "Docstring generator";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ v1kko ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 617356b42c4e..c9891244c4f3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2736,6 +2736,8 @@ self: super: with self; {
 
   downloader-cli = callPackage ../development/python-modules/downloader-cli { };
 
+  doq = callPackage ../development/python-modules/doq { };
+
   dparse = callPackage ../development/python-modules/dparse { };
 
   dparse2 = callPackage ../development/python-modules/dparse2 { };
