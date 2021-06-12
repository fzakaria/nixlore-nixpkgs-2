From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] staticjinja: add version test
Date: Sat, 12 Jun 2021 16:30:38 +0000
Message-ID: <126690.patch.1b2678e633e8@nixpkgs.nixlore.dev>
In-Reply-To: <126690@nixpkgs.nixlore.dev>
References: <126690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126690/commits/1b2678e633e85e1d1df0bde63dba088bfcca0764
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/staticjinja/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/staticjinja/default.nix b/pkgs/development/python-modules/staticjinja/default.nix
index 7bf28eee8329..9551dbd793b4 100644
--- a/pkgs/development/python-modules/staticjinja/default.nix
+++ b/pkgs/development/python-modules/staticjinja/default.nix
@@ -8,6 +8,9 @@
 , pytestCheckHook
 , pytest-check
 , markdown
+
+, testVersion
+, staticjinja
 }:
 
 buildPythonPackage rec {
@@ -44,6 +47,10 @@ buildPythonPackage rec {
     export PATH="$PATH:$out/bin";
   '';
 
+  passthru.tests.version = testVersion {
+    package = staticjinja;
+  };
+
   meta = with lib; {
     description = "A library and cli tool that makes it easy to build static sites using Jinja2";
     homepage = "https://staticjinja.readthedocs.io/en/latest/";
