From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.hrepr: init at 0.4.0
Date: Mon, 24 Jan 2022 20:32:55 +0000
Message-ID: <156598.patch.c727a9c52a43@nixpkgs.nixlore.dev>
In-Reply-To: <156598@nixpkgs.nixlore.dev>
References: <156598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156598/commits/c727a9c52a43d64556a856c9c43b9a7c3bf355f2
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hrepr/default.nix          | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/hrepr/default.nix

diff --git a/pkgs/development/python-modules/hrepr/default.nix b/pkgs/development/python-modules/hrepr/default.nix
new file mode 100644
index 000000000000..d9ff2f4dda28
--- /dev/null
+++ b/pkgs/development/python-modules/hrepr/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, poetry-core
+, dataclasses
+, ovld
+}:
+
+buildPythonPackage rec {
+  pname = "hrepr";
+  version = "0.4.0";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-wRPGYabGk6UXj5JoUWWnmf/bkwgL71EPqTminxZ3uxg=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace "poetry.masonry.api" "poetry.core.masonry.api"
+  '';
+
+  buildInputs = [ poetry-core ];
+  propagatedBuildInputs = [ ovld ];
+
+  pythonImportsCheck = [ "hrepr" ];
+
+  meta = with lib; {
+    description = "Advanced multiple dispatch for Python functions";
+    homepage = "https://github.com/breuleux/hrepr";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b14dcc466a33..ea40552db75b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3779,6 +3779,8 @@ in {
 
   httpx-socks = callPackage ../development/python-modules/httpx-socks { };
 
+  hrepr = callPackage ../development/python-modules/hrepr { };
+
   huawei-lte-api = callPackage ../development/python-modules/huawei-lte-api { };
 
   huey = callPackage ../development/python-modules/huey { };
