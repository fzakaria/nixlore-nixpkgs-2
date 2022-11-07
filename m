From: "Samuel W. Flint" <swflint@flintfam.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.boa-api: init at 0.1.14
Date: Mon, 07 Nov 2022 19:12:37 +0000
Message-ID: <200072.patch.73a0dfb4498d@nixpkgs.nixlore.dev>
In-Reply-To: <200072@nixpkgs.nixlore.dev>
References: <200072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200072/commits/73a0dfb4498d68b5989fac8f12318c1d9dbd5bf1
X-GitHub-Login: swflint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/boa-api/default.nix        | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/boa-api/default.nix

diff --git a/pkgs/development/python-modules/boa-api/default.nix b/pkgs/development/python-modules/boa-api/default.nix
new file mode 100644
index 000000000000..038d9b2c65ab
--- /dev/null
+++ b/pkgs/development/python-modules/boa-api/default.nix
@@ -0,0 +1,25 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+}:
+
+buildPythonPackage rec {
+  pname = "boa-api";
+  version = "0.1.14";
+
+  src = fetchFromGitHub {
+    owner = "boalang";
+    repo = "api-python";
+    rev = "v${version}";
+    sha256 = "sha256-8tt68NLi5ewSKiHdu3gDawTBPylbDmB4zlUUqa7EQuY=";
+  };
+
+  pythonImportsCheck = [ "boaapi" ];
+
+  meta = {
+    homepage = "https://github.com/boalang/api-python";
+    description = "Python client API for communicating with Boa's (https://boa.cs.iastate.edu/) XML-RPC based services";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ swflint ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3810767e7d2a..c94887834aa6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1311,6 +1311,8 @@ self: super: with self; {
 
   bme680 = callPackage ../development/python-modules/bme680 { };
 
+  boa-api = callPackage ../development/python-modules/boa-api { };
+
   bokeh = callPackage ../development/python-modules/bokeh { };
 
   boltons = callPackage ../development/python-modules/boltons { };
