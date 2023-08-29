From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.pydiscourse: update ordering
Date: Tue, 29 Aug 2023 13:29:21 +0000
Message-ID: <252145.patch.42b7ffe5611a@nixpkgs.nixlore.dev>
In-Reply-To: <252145@nixpkgs.nixlore.dev>
References: <252145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252145/commits/42b7ffe5611a53db33d4c68997c893b0dc00f653
X-GitHub-Login: Dettorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- minor formatting tweaks
---
 .../python-modules/pydiscourse/default.nix     | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pydiscourse/default.nix b/pkgs/development/python-modules/pydiscourse/default.nix
index 158954b711b65..d17c719196e16 100644
--- a/pkgs/development/python-modules/pydiscourse/default.nix
+++ b/pkgs/development/python-modules/pydiscourse/default.nix
@@ -13,10 +13,6 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.7";
 
-  nativeCheckInputs = [
-    unittestCheckHook
-  ];
-
   src = fetchFromGitHub {
     owner = "pydiscourse";
     repo = pname;
@@ -24,14 +20,22 @@ buildPythonPackage rec {
     hash = "sha256-peDkXRcD/ieWYWXqv8hPxTSNRXBHcb/3sj/JJSF2RYg=";
   };
 
-  propagatedBuildInputs = [ requests ];
+  propagatedBuildInputs = [
+    requests
+  ];
+
+  nativeCheckInputs = [
+    unittestCheckHook
+  ];
 
-  pythonImportsCheck = [ "pydiscourse" ];
+  pythonImportsCheck = [
+    "pydiscourse"
+  ];
 
   meta = with lib; {
+    description = "A Python library for working with Discourse";
     homepage = "https://github.com/pydiscourse/pydiscourse";
     changelog = "https://github.com/pydiscourse/pydiscourse/releases/tag/v${version}";
-    description = "A Python library for working with Discourse";
     license = licenses.mit;
     maintainers = with maintainers; [ Dettorer ];
   };
