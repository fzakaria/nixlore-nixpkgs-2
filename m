From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rich: add some key reverse dependencies to passthru.tests
Date: Thu, 14 Jul 2022 19:27:38 +0000
Message-ID: <181503.patch.7e75f62b3e65@nixpkgs.nixlore.dev>
In-Reply-To: <181503@nixpkgs.nixlore.dev>
References: <181503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181503/commits/7e75f62b3e658889df6e623edc1391175ae62ce7
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rich/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/rich/default.nix b/pkgs/development/python-modules/rich/default.nix
index 805f3cf6e9a3..95361563533a 100644
--- a/pkgs/development/python-modules/rich/default.nix
+++ b/pkgs/development/python-modules/rich/default.nix
@@ -8,6 +8,12 @@
 , pygments
 , typing-extensions
 , pytestCheckHook
+
+# for passthru.tests
+, enrich
+, httpie
+, rich-rst
+, textual
 }:
 
 buildPythonPackage rec {
@@ -40,6 +46,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "rich" ];
 
+  passthru.tests = {
+    inherit enrich httpie rich-rst textual;
+  };
+
   meta = with lib; {
     description = "Render rich text, tables, progress bars, syntax highlighting, markdown and more to the terminal";
     homepage = "https://github.com/Textualize/rich";
