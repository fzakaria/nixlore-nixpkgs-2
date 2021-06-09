From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/54] sphinx: Normalize the filename with NFC
Date: Wed, 09 Jun 2021 22:28:21 +0000
Message-ID: <126411.patch.2c5c8ce99b7d@nixpkgs.nixlore.dev>
In-Reply-To: <126411@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411/commits/2c5c8ce99b7d11072b4a9573b01d2c7eed1a7793
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original problem with the normalization of the filename only
occurred because it was in NFC. However, when trying to fix it by
`mv`ing the file to a normalization-indifferent name, I used the NFD
normalized name from my file system. This means it only works on
normalizing file systems. The filename must be in the original encoding
and will be normalized by normalizing file systems like HFS+.
---
 pkgs/development/python-modules/sphinx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
index 3f797909a707..374838df54f0 100644
--- a/pkgs/development/python-modules/sphinx/default.nix
+++ b/pkgs/development/python-modules/sphinx/default.nix
@@ -39,7 +39,7 @@ buildPythonPackage rec {
     sha256 = "129x3kljxq7sbg5cc12z3cmjsili6l3qrsxllkx97id1a85f7zmj";
     extraPostFetch = ''
       cd $out
-      mv tests/roots/test-images/testimäge.png \
+      mv tests/roots/test-images/testimäge.png \
         tests/roots/test-images/testimæge.png
       patch -p1 < ${./0001-test-images-Use-normalization-equivalent-character.patch}
     '';
