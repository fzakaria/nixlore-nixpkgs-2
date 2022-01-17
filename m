From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] chore: get git tests to work
Date: Mon, 17 Jan 2022 15:33:23 +0000
Message-ID: <155385.patch.9ef0514ca038@nixpkgs.nixlore.dev>
In-Reply-To: <155385@nixpkgs.nixlore.dev>
References: <155385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155385/commits/9ef0514ca0382118d55627dd2af85a8dc4b55085
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pdm-pep517/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pdm-pep517/default.nix b/pkgs/development/python-modules/pdm-pep517/default.nix
index b0e45125bfe5..5b4a6f54af53 100644
--- a/pkgs/development/python-modules/pdm-pep517/default.nix
+++ b/pkgs/development/python-modules/pdm-pep517/default.nix
@@ -18,13 +18,16 @@ buildPythonPackage rec {
     sha256 = "sha256-2o2FuuvS5PW7uhxl3EGBP75CZ3dcyjPoug1k0irl51c=";
   };
 
-  disabledTests = [
-    "test_project_version_use_scm"
-  ];
+  preCheck = ''
+    HOME=$TMPDIR
+
+    git config --global user.name nobody
+    git config --global user.email nobody@example.com
+  '';
 
   checkInputs = [
-    git
     pytestCheckHook
+    git
     pytest-cov
   ];
 
