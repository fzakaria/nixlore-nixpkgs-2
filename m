From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] circup: relaex semver constraint
Date: Thu, 04 May 2023 06:34:24 +0000
Message-ID: <229823.patch.10e9e7ccfec1@nixpkgs.nixlore.dev>
In-Reply-To: <229823@nixpkgs.nixlore.dev>
References: <229823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229823/commits/10e9e7ccfec1c883329b21f29c69a79db1153c42
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/circup/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/tools/circup/default.nix b/pkgs/development/tools/circup/default.nix
index 429b1a179c2a..4767e638eca7 100644
--- a/pkgs/development/tools/circup/default.nix
+++ b/pkgs/development/tools/circup/default.nix
@@ -17,8 +17,13 @@ python3.pkgs.buildPythonApplication rec {
 
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
 
+  pythonRelaxDeps = [
+    "semver"
+  ];
+
   nativeBuildInputs = with python3.pkgs; [
     setuptools-scm
+    pythonRelaxDepsHook
   ];
 
   propagatedBuildInputs = with python3.pkgs; [
