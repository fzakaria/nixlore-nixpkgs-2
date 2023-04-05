From: "Artur Cygan" <arczicygan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] echidna: 2.0.5 -> 2.1.0
Date: Wed, 05 Apr 2023 16:09:39 +0000
Message-ID: <224837.patch.2d75e63a04fd@nixpkgs.nixlore.dev>
In-Reply-To: <224837@nixpkgs.nixlore.dev>
References: <224837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224837/commits/2d75e63a04fdec7a82b6f148680157a4e3879887
X-GitHub-Login: arcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/echidna/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/security/echidna/default.nix b/pkgs/tools/security/echidna/default.nix
index fcd94f66fbc5..5b01ce5a834f 100644
--- a/pkgs/tools/security/echidna/default.nix
+++ b/pkgs/tools/security/echidna/default.nix
@@ -6,17 +6,18 @@
 , hashable, hevm, hpack, html-entities, lens, ListLike, MonadRandom, mtl
 , optparse-applicative, process, random, semver, tasty, tasty-hunit
 , tasty-quickcheck, text, transformers, unix, unliftio, unordered-containers
-, vector, vector-instances, vty, yaml
+, vector, vector-instances, vty, yaml, code-page, html-conduit, http-conduit
+, with-utf8, xml-conduit
 }:
 mkDerivation rec {
   pname = "echidna";
-  version = "2.0.5";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "crytic";
     repo = "echidna";
     rev = "v${version}";
-    sha256 = "sha256-8bChe+qA4DowfuwsR5wLckb56fXi102g8vL2gAH/kYE=";
+    sha256 = "sha256-2Big7mg/ZdpLZgd26l0SjlgMNjwgIbkF41qmU8uoOlE=";
   };
 
   isLibrary = true;
@@ -26,7 +27,7 @@ mkDerivation rec {
     data-has directory exceptions extra filepath hashable hevm html-entities
     lens ListLike MonadRandom mtl optparse-applicative process random semver
     text transformers unix unliftio unordered-containers vector vector-instances
-    vty yaml
+    vty yaml code-page html-conduit http-conduit with-utf8 xml-conduit
   ];
   libraryToolDepends = [ hpack ];
   executableHaskellDepends = libraryHaskellDepends;
