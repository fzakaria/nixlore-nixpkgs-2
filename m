From: "yourfavouriteuncle" <facata@cock.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.python-lsp-black: init at 1.0.0
Date: Thu, 15 Jul 2021 23:48:10 +0000
Message-ID: <130327.patch.13d52dda4b18@nixpkgs.nixlore.dev>
In-Reply-To: <130327@nixpkgs.nixlore.dev>
References: <130327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130327/commits/13d52dda4b18a22e6dead85acf868f03347ca9eb
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++++
 .../python-lsp-black/default.nix              | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-lsp-black/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 98ac2f8dfac0..91c8b35d0b16 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12058,6 +12058,12 @@
       fingerprint = "FD0A C425 9EF5 4084 F99F 9B47 2ACC 9749 7C68 FAD4";
     }];
   };
+  yourfavouriteuncle = {
+    name = "yourfavouriteuncle";
+    email = "facata@cock.li";
+    github = "yourfavouriteuncle";
+    githubId = 75366929;
+  };
   zane = {
     name = "Zane van Iperen";
     email = "zane@zanevaniperen.com";
diff --git a/pkgs/development/python-modules/python-lsp-black/default.nix b/pkgs/development/python-modules/python-lsp-black/default.nix
new file mode 100644
index 000000000000..0cae8130c01c
--- /dev/null
+++ b/pkgs/development/python-modules/python-lsp-black/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, black
+, toml
+, pytestCheckHook
+, python-lsp-server
+, isPy3k
+}:
+
+buildPythonPackage rec {
+  pname = "python-lsp-black";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "python-lsp";
+    repo = "python-lsp-black";
+    rev = "v${version}";
+    sha256 = "1blxhj70jxb9xfbd4dxqikd262n6dn9dw5qhyml5yvdwxbv0bybc";
+  };
+
+  disabled = !isPy3k;
+
+  checkInputs = [ pytestCheckHook ];
+
+  propagatedBuildInputs = [ black toml python-lsp-server ];
+
+  meta = with lib; {
+    homepage = "https://github.com/python-lsp/python-lsp-black";
+    description = "python-lsp-server plugin that adds support to black autoformatter";
+    license = licenses.mit;
+    maintainers = [ yourfavouriteuncle ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 26b8b45cc5db..0a2e0feca183 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7014,6 +7014,8 @@ in {
 
   python-louvain = callPackage ../development/python-modules/python-louvain { };
 
+  python-lsp-black = callPackage ../development/python-modules/python-lsp-black { };
+
   python-lsp-jsonrpc = callPackage ../development/python-modules/python-lsp-jsonrpc { };
 
   python-lsp-server = callPackage ../development/python-modules/python-lsp-server { };
