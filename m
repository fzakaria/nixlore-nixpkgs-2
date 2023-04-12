From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.duckduckgo-search: init 2.8.5
Date: Wed, 12 Apr 2023 04:45:21 +0000
Message-ID: <225842.patch.8a344794fcee@nixpkgs.nixlore.dev>
In-Reply-To: <225842@nixpkgs.nixlore.dev>
References: <225842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225842/commits/8a344794fcee8b31584a060c4577a646d0eb430c
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/deedy5/duckduckgo_search/releases/tag/v2.8.5
---
 .../duckduckgo-search/default.nix             | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/duckduckgo-search/default.nix

diff --git a/pkgs/development/python-modules/duckduckgo-search/default.nix b/pkgs/development/python-modules/duckduckgo-search/default.nix
new file mode 100644
index 000000000000..6f38f7264e68
--- /dev/null
+++ b/pkgs/development/python-modules/duckduckgo-search/default.nix
@@ -0,0 +1,37 @@
+{ buildPythonPackage
+, fetchFromGitHub
+, lib
+, setuptools
+, requests
+, click
+}:
+
+buildPythonPackage rec {
+  pname = "duckduckgo-search";
+  version = "2.8.5";
+
+  src = fetchFromGitHub {
+    owner = "deedy5";
+    repo = "duckduckgo_search";
+    rev = "v${version}";
+    hash = "sha256-UXh3+kBfkylt5CIXbYTa/vniEETUvh4steUrUg5MqYU=";
+  };
+
+  format = "pyproject";
+
+  nativeBuildInputs = [ setuptools ];
+
+  propagatedBuildInputs = [
+    requests
+    click
+  ];
+
+  pythonImportsCheck = [ "duckduckgo_search" ];
+
+  meta = {
+    description = "A python CLI and library for searching for words, documents, images, videos, news, maps and text translation using the DuckDuckGo.com search engine";
+    homepage = "https://github.com/deedy5/duckduckgo_search";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 82374abcafb2..208e10b22674 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2931,6 +2931,8 @@ self: super: with self; {
 
   duckdb-engine = callPackage ../development/python-modules/duckdb-engine { };
 
+  duckduckgo-search = callPackage ../development/python-modules/duckduckgo-search { };
+
   duecredit = callPackage ../development/python-modules/duecredit { };
 
   duet = callPackage ../development/python-modules/duet { };
