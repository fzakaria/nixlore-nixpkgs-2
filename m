From: "Masayuki Takeda" <mtakeda.enigsol@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simplestreams: init at 2020-06-29
Date: Fri, 24 Jul 2020 07:49:10 +0000
Message-ID: <93748.patch.6ce09b394d69@nixpkgs.nixlore.dev>
In-Reply-To: <93748@nixpkgs.nixlore.dev>
References: <93748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93748/commits/6ce09b394d699b0abf81e5a2f56a2205dc0698ef
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/simplestreams/default.nix  | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/simplestreams/default.nix

diff --git a/pkgs/development/python-modules/simplestreams/default.nix b/pkgs/development/python-modules/simplestreams/default.nix
new file mode 100644
index 000000000000..69920884e87e
--- /dev/null
+++ b/pkgs/development/python-modules/simplestreams/default.nix
@@ -0,0 +1,21 @@
+{ lib, fetchgit, pythonPackages }:
+
+pythonPackages.buildPythonPackage rec {
+  pname = "simplestreams";
+  version = "2020-06-29";
+
+  src = fetchgit {
+    url = "https://git.launchpad.net/simplestreams";
+    rev = "ff048fdb5d2f4e5b5218107d42f1c86f0a783bfb";
+    sha256 = "0y0mhzjyzp90nmfxasknajfmra5jhll5sf3v67sdkwlscb2f3s96";
+  };
+
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://launchpad.net/simplestreams";
+    description = "A python library and some tools for interacting with simple streams format";
+    license = licenses.agpl3;
+    maintainers = with maintainers; [ mt-caret ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 626ed1d57f87..d49b55f2657e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3579,6 +3579,8 @@ in {
 
   screeninfo = callPackage ../development/python-modules/screeninfo { };
 
+  simplestreams = callPackage ../development/python-modules/simplestreams { };
+
   ssdeep = callPackage ../development/python-modules/ssdeep { };
 
   ssdp = callPackage ../development/python-modules/ssdp { };
