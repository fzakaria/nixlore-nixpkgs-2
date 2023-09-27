From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] python3Packages.hs-dbus-signature: fix pythonImportsCheckPhase
Date: Wed, 27 Sep 2023 00:05:03 +0000
Message-ID: <257527.patch.623b7ae86d9c@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527/commits/623b7ae86d9c75bf60f0c1380113f0aa2645d199
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/hs-dbus-signature/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/hs-dbus-signature/default.nix b/pkgs/development/python-modules/hs-dbus-signature/default.nix
index ebf8de2f5668..33a693ad03e5 100644
--- a/pkgs/development/python-modules/hs-dbus-signature/default.nix
+++ b/pkgs/development/python-modules/hs-dbus-signature/default.nix
@@ -14,9 +14,12 @@ buildPythonPackage rec {
     hash = "sha256-NNnTcSX+K8zU+sj1QBd13h7aEXN9VqltJMNWCuhgZ6I=";
   };
 
+  propagatedBuildInputs = [
+    hypothesis
+  ];
+
   nativeCheckInputs = [
     pytestCheckHook
-    hypothesis
   ];
 
   pythonImportsCheck = [ "hs_dbus_signature" ];
