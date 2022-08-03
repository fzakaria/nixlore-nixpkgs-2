From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cmake-language-server: fix build using latest pygls version
Date: Wed, 03 Aug 2022 01:30:41 +0000
Message-ID: <184933.patch.1a03d094f47a@nixpkgs.nixlore.dev>
In-Reply-To: <184933@nixpkgs.nixlore.dev>
References: <184933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184933/commits/1a03d094f47a0f6ceac1a9de6bc52be2a954268d
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/cmake-language-server/default.nix    |  3 +++
 .../cmake-language-server/use-latest-pygls.patch    | 13 +++++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/development/tools/misc/cmake-language-server/use-latest-pygls.patch

diff --git a/pkgs/development/tools/misc/cmake-language-server/default.nix b/pkgs/development/tools/misc/cmake-language-server/default.nix
index 12c14fcb73b4..deb5599770f0 100644
--- a/pkgs/development/tools/misc/cmake-language-server/default.nix
+++ b/pkgs/development/tools/misc/cmake-language-server/default.nix
@@ -24,6 +24,9 @@ buildPythonApplication rec {
   patches = [
     # Test timeouts occasionally cause the build to fail
     ./disable-test-timeouts.patch
+
+    # cmake-language-server depends on pygls 0.11, but still works with 0.12
+    ./use-latest-pygls.patch
   ];
 
   postPatch = ''
diff --git a/pkgs/development/tools/misc/cmake-language-server/use-latest-pygls.patch b/pkgs/development/tools/misc/cmake-language-server/use-latest-pygls.patch
new file mode 100644
index 000000000000..5e1d80dd8788
--- /dev/null
+++ b/pkgs/development/tools/misc/cmake-language-server/use-latest-pygls.patch
@@ -0,0 +1,13 @@
+diff --git a/pyproject.toml b/pyproject.toml
+index bc6251d..39d6686 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -19,7 +19,7 @@ classifiers = [
+ 
+ [tool.poetry.dependencies]
+ python = "^3.6"
+-pygls = "^0.11"
++pygls = "^0.12"
+ pyparsing = "^2.4"
+ importlib-metadata = {version = "^4.8", python = "<3.8"}
+ 
