From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_cmake-language-server:_0.1.5_=E2=86=92_0.1.6?=
Date: Thu, 04 Aug 2022 16:59:33 +0000
Message-ID: <185144.patch.018acd1e677e@nixpkgs.nixlore.dev>
In-Reply-To: <185144@nixpkgs.nixlore.dev>
References: <185144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185144/commits/018acd1e677e7c4cf5e629ad31d559506715218a
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/cmake-language-server/default.nix    |  7 ++-----
 .../cmake-language-server/use-latest-pygls.patch    | 13 -------------
 2 files changed, 2 insertions(+), 18 deletions(-)
 delete mode 100644 pkgs/development/tools/misc/cmake-language-server/use-latest-pygls.patch

diff --git a/pkgs/development/tools/misc/cmake-language-server/default.nix b/pkgs/development/tools/misc/cmake-language-server/default.nix
index 8f712e7238be..168c40911e68 100644
--- a/pkgs/development/tools/misc/cmake-language-server/default.nix
+++ b/pkgs/development/tools/misc/cmake-language-server/default.nix
@@ -11,22 +11,19 @@
 
 buildPythonApplication rec {
   pname = "cmake-language-server";
-  version = "0.1.5";
+  version = "0.1.6";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "regen100";
     repo = pname;
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-4GchuxArSJKnl28ckefJgbqxyf1fOU0DUj8R50upTcQ=";
+    sha256 = "sha256-B7dhCQo3g2E8+fzyl1RhaYQE6TFoqoLtp9Z7sZcv5xk=";
   };
 
   patches = [
     # Test timeouts occasionally cause the build to fail
     ./disable-test-timeouts.patch
-
-    # cmake-language-server depends on pygls 0.11, but still works with 0.12
-    ./use-latest-pygls.patch
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/development/tools/misc/cmake-language-server/use-latest-pygls.patch b/pkgs/development/tools/misc/cmake-language-server/use-latest-pygls.patch
deleted file mode 100644
index 3ff3171aa3b3..000000000000
--- a/pkgs/development/tools/misc/cmake-language-server/use-latest-pygls.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/pyproject.toml b/pyproject.toml
-index 417df1d..0f59857 100644
---- a/pyproject.toml
-+++ b/pyproject.toml
-@@ -19,7 +19,7 @@ classifiers = [
- 
- [tool.poetry.dependencies]
- python = "^3.6"
--pygls = "^0.11"
-+pygls = "^0.12"
- importlib-metadata = {version = "^4.8", python = "<3.8"}
- 
- [tool.poetry.dev-dependencies]
