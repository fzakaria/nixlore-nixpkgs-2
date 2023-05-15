From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/46] libbde-python: init at 20221031
Date: Mon, 15 May 2023 13:31:01 +0000
Message-ID: <232046.patch.0303d48cdfb4@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/0303d48cdfb44f38665b26096b6103b8ffed7e59
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libbde-python/default.nix  | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/libbde-python/default.nix

diff --git a/pkgs/development/python-modules/libbde-python/default.nix b/pkgs/development/python-modules/libbde-python/default.nix
new file mode 100644
index 000000000000..edbd3bc248cf
--- /dev/null
+++ b/pkgs/development/python-modules/libbde-python/default.nix
@@ -0,0 +1,21 @@
+{ buildPythonPackage, fetchPypi, lib }:
+
+buildPythonPackage rec {
+  pname = "libbde-python";
+
+  version = "20221031";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-62n9EgbdokMmmh3KQnFJdVZLVaRYc2ARyTwRJ10jOzA=";
+  };
+
+  meta = with lib; {
+    description = "libbde is a library to access the BitLocker Drive Encryption (BDE) format";
+    downloadPage = "https://github.com/libyal/libbde/releases";
+    homepage = "https://github.com/libyal/libbde/";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d8bf3b8ef046..94154d216344 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5579,6 +5579,8 @@ self: super: with self; {
     inherit (pkgs) libasyncns;
   };
 
+  libbde-python = callPackage ../development/python-modules/libbde-python { };
+
   libcloud = callPackage ../development/python-modules/libcloud { };
 
   libcst = callPackage ../development/python-modules/libcst { };
