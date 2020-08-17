From: "Konstantinos Lambrou-Latreille" <kolam@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] added argparse python package
Date: Mon, 17 Aug 2020 19:07:27 +0000
Message-ID: <95710.patch.ce2ca413f435@nixpkgs.nixlore.dev>
In-Reply-To: <95710@nixpkgs.nixlore.dev>
References: <95710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95710/commits/ce2ca413f435e491e618e92a8e78dfe2eba2d12d
X-GitHub-Login: koslambrou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++++++
 .../python-modules/argparse/default.nix       | 19 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/argparse/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index cc3c6b2a2213..6d38f3382a5c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4414,6 +4414,12 @@
     githubId = 524268;
     name = "Koral";
   };
+  koslambrou = {
+    email = "koslambrou@gmail.com";
+    github = "koslambrou";
+    githubId = 2037002;
+    name = "Konstantinos";
+  };
   kovirobi = {
     email = "kovirobi@gmail.com";
     github = "kovirobi";
diff --git a/pkgs/development/python-modules/argparse/default.nix b/pkgs/development/python-modules/argparse/default.nix
new file mode 100644
index 000000000000..a18cd57c3430
--- /dev/null
+++ b/pkgs/development/python-modules/argparse/default.nix
@@ -0,0 +1,19 @@
+{ buildPythonPackage
+, fetchurl
+, lib
+}:
+buildPythonPackage rec {
+  name = "argparse";
+  version = "1.4.0";
+  src = fetchurl {
+    url = "https://files.pythonhosted.org/packages/18/dd/e617cfc3f6210ae183374cd9f6a26b20514bbb5a792af97949c5aacddf0f/${name}-${version}.tar.gz";
+    sha256 = "62b089a55be1d8949cd2bc7e0df0bddb9e028faefc8c32038cc84862aefdd6e4";
+};
+  format = "setuptools";
+  meta = with lib; {
+    homepage = "https://github.com/ThomasWaldmann/argparse/";
+    license = licenses.psfl;
+    description = "Python command-line parsing library";
+    maintainers = [ maintainers.koslambrou ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 76e5fd9dcd1b..5efc75c1b443 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -208,6 +208,8 @@ in {
 
   argon2_cffi = callPackage ../development/python-modules/argon2_cffi { };
 
+  argparse = callPackage ../development/python-modules/argparse { };
+
   aria2p = callPackage ../development/python-modules/aria2p { inherit (pkgs) aria2; };
 
   arviz = callPackage ../development/python-modules/arviz { };
