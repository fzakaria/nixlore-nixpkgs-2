From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.langchain: disable integration_tests with pytestFlagsArray
Date: Fri, 12 May 2023 00:46:04 +0000
Message-ID: <231383.patch.0ca672544873@nixpkgs.nixlore.dev>
In-Reply-To: <231383@nixpkgs.nixlore.dev>
References: <231383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231383/commits/0ca6725448732653f82e79a6c804551e9e3eb925
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

some tests require files in integration_tests/examples
---
 pkgs/development/python-modules/langchain/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/langchain/default.nix b/pkgs/development/python-modules/langchain/default.nix
index ef310f867576..a8b68bca3f99 100644
--- a/pkgs/development/python-modules/langchain/default.nix
+++ b/pkgs/development/python-modules/langchain/default.nix
@@ -208,10 +208,10 @@ buildPythonPackage rec {
     responses
   ];
 
-  preCheck = ''
+  pytestFlagsArray = [
     # integration_tests have many network, db access and require `OPENAI_API_KEY`, etc.
-    rm -r tests/integration_tests
-  '';
+    "--ignore=tests/integration_tests"
+  ];
 
   disabledTests = [
     # these tests have db access
