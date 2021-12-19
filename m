From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] pythonPackages.asgineer: Add test inputs
Date: Sun, 19 Dec 2021 20:47:45 +0000
Message-ID: <151364.patch.87419823ada3@nixpkgs.nixlore.dev>
In-Reply-To: <151364@nixpkgs.nixlore.dev>
References: <151364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151364/commits/87419823ada3f19b0c5fc5cac26614b8c48417ac
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
Suggested-by: Joachim Ernst <mail-maintainer@0x4A6F.dev>
---
 pkgs/development/python-modules/asgineer/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/asgineer/default.nix b/pkgs/development/python-modules/asgineer/default.nix
index 082fa7a056fe..3a1861bbd182 100644
--- a/pkgs/development/python-modules/asgineer/default.nix
+++ b/pkgs/development/python-modules/asgineer/default.nix
@@ -1,6 +1,8 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, pytestCheckHook
+, requests
 }:
 
 buildPythonPackage rec {
@@ -15,7 +17,10 @@ buildPythonPackage rec {
     sha256 = "0hd1i9pc8m7sc8bkn31q4ygkmnl5vklrcziq9zkdiqaqm8clyhcx";
   };
 
-  doCheck = false;
+  checkInputs = [
+    pytestCheckHook
+    requests
+  ];
 
   meta = with lib; {
     description = "A really thin ASGI web framework";
