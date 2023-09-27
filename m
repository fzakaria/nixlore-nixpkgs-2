From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] python3Packages.dataclasses-serialization: fix pythonImportsCheckPhase
Date: Wed, 27 Sep 2023 00:04:38 +0000
Message-ID: <257527.patch.f224ad982c17@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527/commits/f224ad982c1711f613ccc0a28bb4021f04e379ae
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dataclasses-serialization/default.nix      | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dataclasses-serialization/default.nix b/pkgs/development/python-modules/dataclasses-serialization/default.nix
index a52135ddaf6f..a16575ad2e8f 100644
--- a/pkgs/development/python-modules/dataclasses-serialization/default.nix
+++ b/pkgs/development/python-modules/dataclasses-serialization/default.nix
@@ -52,10 +52,12 @@ buildPythonPackage rec {
   ];
 
   pythonImportsCheck = [
-    "dataclasses_serialization.bson"
     "dataclasses_serialization.json"
     "dataclasses_serialization.serializer_base"
   ];
+  pythonImportsExtrasCheck = [
+    "dataclasses_serialization.bson"
+  ];
 
   meta = {
     description = "Serialize/deserialize Python dataclasses to various other data formats";
