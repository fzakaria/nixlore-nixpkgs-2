From: "jacobi petrucciani" <j@cobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.lizard: init at 1.17.10
Date: Wed, 17 Aug 2022 18:39:36 +0000
Message-ID: <187155.patch.981a68fb53cc@nixpkgs.nixlore.dev>
In-Reply-To: <187155@nixpkgs.nixlore.dev>
References: <187155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187155/commits/981a68fb53cc40b217cdc6fd2c3b1ed8b8e0fae4
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lizard/default.nix         | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/lizard/default.nix

diff --git a/pkgs/development/python-modules/lizard/default.nix b/pkgs/development/python-modules/lizard/default.nix
new file mode 100644
index 000000000000..c425c8078818
--- /dev/null
+++ b/pkgs/development/python-modules/lizard/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, pytestCheckHook
+, mock
+, jinja2
+}:
+
+buildPythonPackage rec {
+  pname = "lizard";
+  version = "1.17.10";
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "terryyin";
+    repo = "lizard";
+    rev = version;
+    sha256 = "sha256-4jq6gXpI1hFtX7ka2c/qQ+S6vZCThKOGhQwJ2FOYItY=";
+  };
+
+  checkInputs = [
+    pytestCheckHook
+    mock
+  ];
+
+  propagatedBuildInputs = [ jinja2 ];
+
+  pythonImportsCheck = [
+    "lizard"
+  ];
+
+  meta = with lib; {
+    description = "Code analyzer without caring the C/C++ header files";
+    homepage = "http://www.lizard.ws";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jpetrucciani ];
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 37e657c5f325..234bd5a4a085 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5216,6 +5216,8 @@ in {
 
   livestreamer-curses = callPackage ../development/python-modules/livestreamer-curses { };
 
+  lizard = callPackage ../development/python-modules/lizard { };
+
   llfuse = callPackage ../development/python-modules/llfuse {
     inherit (pkgs) fuse;
   };
