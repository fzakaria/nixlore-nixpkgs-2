From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pinnwand: 1.2.0 -> 1.2.1
Date: Wed, 03 Jun 2020 21:14:36 +0000
Message-ID: <89444.patch.45d5dc2aa928@nixpkgs.nixlore.dev>
In-Reply-To: <89444@nixpkgs.nixlore.dev>
References: <89444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89444/commits/45d5dc2aa928bac6dc52b9087ecdc3c8d065cab5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/pinnwand/add-build-backend.patch | 12 ------------
 pkgs/servers/pinnwand/default.nix             |  9 ++-------
 2 files changed, 2 insertions(+), 19 deletions(-)
 delete mode 100644 pkgs/servers/pinnwand/add-build-backend.patch

diff --git a/pkgs/servers/pinnwand/add-build-backend.patch b/pkgs/servers/pinnwand/add-build-backend.patch
deleted file mode 100644
index 2236cb5fc086..000000000000
--- a/pkgs/servers/pinnwand/add-build-backend.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/pyproject.toml b/pyproject.toml
-index 3c4e87e..af27304 100644
---- a/pyproject.toml
-+++ b/pyproject.toml
-@@ -58,5 +58,6 @@ exclude = '''
- pinnwand = 'pinnwand.__main__:main'
- 
- [build-system]
--requires = ["setuptools", "wheel"]
-+requires = ["poetry>=0.12"]
-+build-backend = "poetry.masonry.api"
- 
diff --git a/pkgs/servers/pinnwand/default.nix b/pkgs/servers/pinnwand/default.nix
index 6c80ba82a114..360e39ab685d 100644
--- a/pkgs/servers/pinnwand/default.nix
+++ b/pkgs/servers/pinnwand/default.nix
@@ -14,21 +14,16 @@ let
   };
 in with python.pkgs; buildPythonApplication rec {
   pname = "pinnwand";
-  version = "1.2.0";
+  version = "1.2.1";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "supakeen";
     repo = pname;
     rev = "v${version}";
-    sha256 = "n5PH21QmU8YAb0WKXAKZR4wjfFTSSOtvlRq7yxRVZNE=";
+    sha256 = "1rk7rpyb4vmqxqqv8k9jpjmgakr3mn1iaqxyj34r74p1n5vfzimq";
   };
 
-  patches = [
-    # https://github.com/supakeen/pinnwand/issues/93
-    ./add-build-backend.patch
-  ];
-
   nativeBuildInputs = [
     poetry
   ];
