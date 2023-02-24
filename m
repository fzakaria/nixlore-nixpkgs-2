From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python310Packages.rebulk: add pythonImportsCheck
Date: Fri, 24 Feb 2023 03:05:01 +0000
Message-ID: <217955.patch.499672e5979a@nixpkgs.nixlore.dev>
In-Reply-To: <217955@nixpkgs.nixlore.dev>
References: <217955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217955/commits/499672e5979ad6376b6131a7d80e0922f0370e62
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rebulk/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/rebulk/default.nix b/pkgs/development/python-modules/rebulk/default.nix
index 49f12b9753c5..f0162657f7b8 100644
--- a/pkgs/development/python-modules/rebulk/default.nix
+++ b/pkgs/development/python-modules/rebulk/default.nix
@@ -14,6 +14,10 @@ buildPythonPackage rec {
   buildInputs = [ pytest pytest-runner ];
   propagatedBuildInputs = [ six regex ];
 
+  pythonImportsCheck = [
+    "rebulk"
+  ];
+
   meta = with lib; {
     description = "Advanced string matching from simple patterns";
     homepage = "https://github.com/Toilal/rebulk/";
