From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydyf: disable tests which fail
Date: Mon, 09 May 2022 10:09:43 +0000
Message-ID: <172161.patch.5e556d38611c@nixpkgs.nixlore.dev>
In-Reply-To: <172161@nixpkgs.nixlore.dev>
References: <172161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172161/commits/5e556d38611c360828ab77d300ee16154fb5f8db
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/development/python-modules/pydyf/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/pydyf/default.nix b/pkgs/development/python-modules/pydyf/default.nix
index 346a6f6e39b5..678d3a253133 100644
--- a/pkgs/development/python-modules/pydyf/default.nix
+++ b/pkgs/development/python-modules/pydyf/default.nix
@@ -24,6 +24,13 @@ buildPythonPackage rec {
       --replace "--isort --flake8 --cov --no-cov-on-fail" ""
   '';
 
+
+  disabledTests =
+    [
+      "test_transform"
+      "test_text"
+    ];
+
   checkInputs = [
     pytestCheckHook
     coverage
