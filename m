From: "Thomas Woolford" <twoolie@blackhats.net.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Make `ipywidgets` dependency optional
Date: Fri, 30 Apr 2021 07:42:30 +0000
Message-ID: <121243.patch.32d77de20f08@nixpkgs.nixlore.dev>
In-Reply-To: <121243@nixpkgs.nixlore.dev>
References: <121243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121243/commits/32d77de20f082a39862a8888d9f2bdb6ba636b17
X-GitHub-Login: twoolie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ipywidgets` is used only in a single function for novelty value, and is not required 99.9% of the time, but pulls in a massive dependency closure from IPython
---
 pkgs/development/python-modules/rich/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rich/default.nix b/pkgs/development/python-modules/rich/default.nix
index 52bef42f270f..b8b5c51f026e 100644
--- a/pkgs/development/python-modules/rich/default.nix
+++ b/pkgs/development/python-modules/rich/default.nix
@@ -10,6 +10,7 @@
 , pygments
 , typing-extensions
 , pytestCheckHook
+, withIPython ? false
 }:
 
 buildPythonPackage rec {
@@ -29,10 +30,10 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     CommonMark
     colorama
-    ipywidgets
     pygments
     typing-extensions
-  ] ++ lib.optional (pythonOlder "3.7") dataclasses;
+  ] ++ lib.optional (pythonOlder "3.7") dataclasses
+    ++ lib.optional withIPython ipywidgets;
 
   checkInputs = [ pytestCheckHook ];
   pythonImportsCheck = [ "rich" ];
