From: "Griffin Smith" <root@gws.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pythonPackages.reprint: Init at 0.6.0
Date: Fri, 24 Sep 2021 14:10:37 +0000
Message-ID: <139330.patch.2b29dcc8d3b1@nixpkgs.nixlore.dev>
In-Reply-To: <139330@nixpkgs.nixlore.dev>
References: <139330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139330/commits/2b29dcc8d3b12aa4aff49c4007dbcc8ea1f8f766
X-GitHub-Login: glittershark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/reprint/default.nix        | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/reprint/default.nix

diff --git a/pkgs/development/python-modules/reprint/default.nix b/pkgs/development/python-modules/reprint/default.nix
new file mode 100644
index 000000000000..e59cb13eb026
--- /dev/null
+++ b/pkgs/development/python-modules/reprint/default.nix
@@ -0,0 +1,41 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, six
+, backports_shutil_get_terminal_size
+, colorama
+}:
+
+buildPythonPackage rec {
+  pname = "reprint";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "Yinzo";
+    repo = pname;
+    rev = "${version}";
+    sha256 = "0jqqskpsi2d0953l4bwyd1id3nx3sqmhscfhq18z9gnwcbbl5lgp";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace ", 'backports.shutil_get_terminal_size'" ""
+  '';
+
+  propagatedBuildInputs = [
+    six
+    backports_shutil_get_terminal_size
+    colorama
+  ];
+
+  pythonImportsCheck = [
+    "reprint"
+  ];
+
+  meta = with lib; {
+    description = "A Python 2/3 module for binding variables and refreshing multi-line output in terminal.";
+    homepage = "https://github.com/Yinzo/reprint";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ glittershark ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d3be3db058fc..95899619357f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8074,6 +8074,8 @@ in {
 
   repoze_who = callPackage ../development/python-modules/repoze_who { };
 
+  reprint = callPackage ../development/python-modules/reprint { };
+
   reproject = callPackage ../development/python-modules/reproject { };
 
   requests-aws4auth = callPackage ../development/python-modules/requests-aws4auth { };
