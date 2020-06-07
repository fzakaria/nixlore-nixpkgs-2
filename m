From: "Markus S. Wamser" <github-dev@mail2013.wamser.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python35: add EOL announcement
Date: Sun, 07 Jun 2020 18:45:32 +0000
Message-ID: <89761.patch.b5aea18a2b32@nixpkgs.nixlore.dev>
In-Reply-To: <89761@nixpkgs.nixlore.dev>
References: <89761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89761/commits/b5aea18a2b32ace541648d9a489e1a1686113486
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index 2def54de12d1..84d3971eced8 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -63,7 +63,7 @@ in {
     inherit passthruFun;
   };
 
-  python35 = callPackage ./cpython {
+  python35 = lib.warn "Python 3.5 will be EOL after 2020-09-13 and removed in the next release (20.09)." (callPackage ./cpython {
     self = python35;
     sourceVersion = {
       major = "3";
@@ -74,7 +74,7 @@ in {
     sha256 = "0jdh9pvx6m6lfz2liwvvhn7vks7qrysqgwn517fkpxb77b33fjn2";
     inherit (darwin) configd;
     inherit passthruFun;
-  };
+  });
 
   python36 = callPackage ./cpython {
     self = python36;
