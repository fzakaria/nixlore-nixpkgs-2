From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruff-lsp: 0.0.39 -> 0.0.40
Date: Mon, 02 Oct 2023 21:11:30 +0000
Message-ID: <258664.patch.8c106e21c991@nixpkgs.nixlore.dev>
In-Reply-To: <258664@nixpkgs.nixlore.dev>
References: <258664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258664/commits/8c106e21c991dbd82c3dc30adb3ecd451ddf8049
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/astral-sh/ruff-lsp/compare/v0.0.39...v0.0.40

Changelog: https://github.com/astral-sh/ruff-lsp/releases/tag/v0.0.40
---
 .../language-servers/ruff-lsp/default.nix      | 18 ++----------------
 1 file changed, 2 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/tools/language-servers/ruff-lsp/default.nix b/pkgs/development/tools/language-servers/ruff-lsp/default.nix
index 0ad76efa9b3e..0676305659d3 100644
--- a/pkgs/development/tools/language-servers/ruff-lsp/default.nix
+++ b/pkgs/development/tools/language-servers/ruff-lsp/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "ruff-lsp";
-  version = "0.0.39";
+  version = "0.0.40";
   pyproject = true;
   disabled = pythonOlder "3.7";
 
@@ -24,23 +24,9 @@ buildPythonPackage rec {
     owner = "astral-sh";
     repo = "ruff-lsp";
     rev = "v${version}";
-    hash = "sha256-hbnSx59uSzXHeAhZPZnCzxl+mCZIdr29uUPfQCsm/Ww=";
+    hash = "sha256-CQ4SDIGhUTn7fdvoGag+XM7HcY+qJyp9McyzpoTQ0tM=";
   };
 
-  patches = [
-    # update tests to fix compatibility with ruff 0.0.291
-    # https://github.com/astral-sh/ruff-lsp/pull/250
-    (fetchpatch {
-      name = "bump-ruff-version.patch";
-      url = "https://github.com/astral-sh/ruff-lsp/commit/35691407c4f489416a46fd2e88ef037b1204feb7.patch";
-      hash = "sha256-D6k2BWDUqN4GBhjspRwg84Idr7fvKMbmAAkG3I1YOH4=";
-      excludes = [
-        "requirements.txt"
-        "requirements-dev.txt"
-      ];
-    })
-  ];
-
   postPatch = ''
     # ruff binary added to PATH in wrapper so it's not needed
     sed -i '/"ruff>=/d' pyproject.toml
