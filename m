From: "Dmitry Ivankov" <divanorama@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghc-gc-hook: mark as broken on Darwin
Date: Tue, 08 Nov 2022 21:41:53 +0000
Message-ID: <200272.patch.4be87dffce27@nixpkgs.nixlore.dev>
In-Reply-To: <200272@nixpkgs.nixlore.dev>
References: <200272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200272/commits/4be87dffce27263aae091705bfbad8aa94baa461
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

failure logs
https://hydra.nixos.org/build/197442797/nixlog/1
```
cbits/hook.c:6:10: error:  fatal error: 'threads.h' file not found
  |
6 | #include <threads.h>
  |          ^
 #include <threads.h>
          ^~~~~~~~~~~
1 error generated.
```

which seems to be unfixable
https://stackoverflow.com/questions/16244153/clang-c11-threads-h-not-found

ZHF: #199919
---
 pkgs/development/haskell-modules/hackage-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 8e0ca37c4a2a..a7c7fa32440d 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -109844,6 +109844,7 @@ self: {
        testHaskellDepends = [ base clock ];
        description = "GHC garbage collection hook";
        license = lib.licenses.bsd3;
+       badPlatforms = lib.platforms.darwin;
      }) {};
 
   "ghc-gc-tune" = callPackage
