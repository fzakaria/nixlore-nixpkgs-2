From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tiptop-py: init at 0.2.8
Date: Wed, 02 Nov 2022 00:39:52 +0000
Message-ID: <199076.patch.4b52514b43ce@nixpkgs.nixlore.dev>
In-Reply-To: <199076@nixpkgs.nixlore.dev>
References: <199076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199076/commits/4b52514b43ce704eecac4795428ddee16918c3e5
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/tiptop-py/default.nix | 35 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/tools/system/tiptop-py/default.nix

diff --git a/pkgs/tools/system/tiptop-py/default.nix b/pkgs/tools/system/tiptop-py/default.nix
new file mode 100644
index 000000000000..66cbc6408cd0
--- /dev/null
+++ b/pkgs/tools/system/tiptop-py/default.nix
@@ -0,0 +1,35 @@
+{ lib, fetchFromGitHub, python3 }:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "tiptop-py";
+  version = "0.2.8";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "nschloe";
+    repo = "tiptop";
+    rev = "v${version}";
+    hash = "sha256-3nrYwcdqGGRvYB5FOW/OCqlRHIlCdkxClBfyKnVC1rQ=";
+  };
+
+  propagatedBuildInputs = with python3.pkgs; [
+    setuptools
+    py-cpuinfo
+    distro
+    psutil
+    rich
+    textual
+  ];
+
+  checkInputs = [ python3.pkgs.pytestCheckHook ];
+
+  pythonImportsCheck = [ "tiptop" ];
+
+  meta = with lib; {
+    description = "Command-line system monitoring tool in the spirit of top";
+    homepage = "https://github.com/nschloe/tiptop";
+    license = licenses.mit;
+    mainProgram = "tiptop";
+    maintainers = with maintainers; [ zendo ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c03ce99e6ed4..b752e989b78a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25738,6 +25738,8 @@ with pkgs;
 
   tiptop = callPackage ../os-specific/linux/tiptop { };
 
+  tiptop-py = callPackage ../tools/system/tiptop-py { };
+
   tpacpi-bat = callPackage ../os-specific/linux/tpacpi-bat { };
 
   trickster = callPackage ../servers/trickster/trickster.nix {};
