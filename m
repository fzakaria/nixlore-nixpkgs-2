From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/61] python3Packages.attr: init at 0.3.2
Date: Mon, 30 Jan 2023 10:02:39 +0000
Message-ID: <213532.patch.9fa8662ec836@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/9fa8662ec83629f43038949bd2bbfda1a97b12e0
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/attr/default.nix           | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/attr/default.nix

diff --git a/pkgs/development/python-modules/attr/default.nix b/pkgs/development/python-modules/attr/default.nix
new file mode 100644
index 000000000000..973fbb7f0445
--- /dev/null
+++ b/pkgs/development/python-modules/attr/default.nix
@@ -0,0 +1,25 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "attr";
+  version = "0.3.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-HO68p2gYHNzOmCdhGx1yjlkr5dKTkRU56j0LC/oRRvQ=";
+  };
+
+  pythonImportsCheck = [
+    "attr"
+  ];
+
+  meta = with lib; {
+    description = "Simple decorator to set attributes of target function or class in a DRY way";
+    homepage = "https://github.com/denis-ryzhkov/attr";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c6af3091cf24..103b4656e129 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -740,6 +740,8 @@ self: super: with self; {
 
   attrdict = callPackage ../development/python-modules/attrdict { };
 
+  attr = callPackage ../development/python-modules/attr { };
+
   attrs = callPackage ../development/python-modules/attrs { };
 
   aubio = callPackage ../development/python-modules/aubio { };
