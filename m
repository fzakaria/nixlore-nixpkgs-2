From: "Dessix" <dessix@dessix.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] poetryPlugins.poetry-plugin-up: remove
Date: Tue, 04 Jul 2023 10:37:53 +0000
Message-ID: <241458.patch.35683bb232bc@nixpkgs.nixlore.dev>
In-Reply-To: <241458@nixpkgs.nixlore.dev>
References: <241458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241458/commits/35683bb232bc4f85a0db1e86a7204223216d7d96
X-GitHub-Login: Dessix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropped support for python-plugin-up which has not been updated past poetry 1.4.2 after 1.5.x's significant change from tomlkit to tomli.
Poetry now includes a built-in update command.
---
 .../package-management/poetry/default.nix     |  1 -
 .../poetry/plugins/poetry-plugin-up.nix       | 43 -------------------
 2 files changed, 44 deletions(-)
 delete mode 100644 pkgs/tools/package-management/poetry/plugins/poetry-plugin-up.nix

diff --git a/pkgs/tools/package-management/poetry/default.nix b/pkgs/tools/package-management/poetry/default.nix
index 5d132c7a842c..f9246b5e5c9f 100644
--- a/pkgs/tools/package-management/poetry/default.nix
+++ b/pkgs/tools/package-management/poetry/default.nix
@@ -33,7 +33,6 @@ let
 
   plugins = with python.pkgs; {
     poetry-audit-plugin = callPackage ./plugins/poetry-audit-plugin.nix { };
-    poetry-plugin-up = callPackage ./plugins/poetry-plugin-up.nix { };
   };
 
   # selector is a function mapping pythonPackages to a list of plugins
diff --git a/pkgs/tools/package-management/poetry/plugins/poetry-plugin-up.nix b/pkgs/tools/package-management/poetry/plugins/poetry-plugin-up.nix
deleted file mode 100644
index 71b7b96c486d..000000000000
--- a/pkgs/tools/package-management/poetry/plugins/poetry-plugin-up.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{ lib
-, fetchFromGitHub
-, buildPythonPackage
-, poetry-core
-, pytestCheckHook
-, pytest-mock
-, poetry
-}:
-
-buildPythonPackage rec {
-  pname = "poetry-plugin-up";
-  version = "0.3.0";
-  format = "pyproject";
-
-  src = fetchFromGitHub {
-    owner = "MousaZeidBaker";
-    repo = pname;
-    rev = "refs/tags/${version}";
-    hash = "sha256-QDfXgLkwh5rfyNZv0S7+cq6ubldXsbuCiTr6VYx8ZQs=";
-  };
-
-  nativeBuildInputs = [
-    poetry-core
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    pytest-mock
-    poetry
-  ];
-
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
-  meta = with lib; {
-    description = "Poetry plugin to simplify package updates";
-    homepage = "https://github.com/MousaZeidBaker/poetry-plugin-up";
-    changelog = "https://github.com/MousaZeidBaker/poetry-plugin-up/releases/tag/${version}";
-    license = licenses.mit;
-    maintainers = [ maintainers.k900 ];
-  };
-}
