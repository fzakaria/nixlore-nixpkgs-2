From: "Alex Ameen" <alex.ameen.tx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fix typos
Date: Sat, 17 Dec 2022 22:02:30 +0000
Message-ID: <206619.patch.824c7a088954@nixpkgs.nixlore.dev>
In-Reply-To: <206619@nixpkgs.nixlore.dev>
References: <206619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206619/commits/824c7a0889540827da6e345f1269d49fee1f41b6
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 3 +--
 lib/tests/misc.nix    | 2 +-
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 1858617f60e6..e5f94940332e 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -312,8 +312,7 @@ rec {
 
 
   /* Non-overridable form of `callPackageWith'.
-     Applying matching args from `auto' and unconditionallly applying `args' to
-     function/file `f'.
+     Applying matching args from `auto' and with `args' to function/file `f'.
 
      nix-repl> f = lib.callWith { x = 1; y = 2; z = -1; } ( { x, y }: x + y )
      nix-repl> f { x = 3; }
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 90818ca785a6..9ebf1724007c 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -1443,7 +1443,7 @@ runTests {
     expr = callWith { x = 1; y = 2; z = -1; } ( args: args.x + args.y ) {
       x = 3;
       y = 4;
-      z = -1;
+      z = -2;
     };
     expected = 7;
   };
