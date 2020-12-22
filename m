From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.apecs-physics: fix build on darwin
Date: Tue, 22 Dec 2020 13:22:09 +0000
Message-ID: <107395.c749537379@nixpkgs.nixlore.dev>
In-Reply-To: <107395@nixpkgs.nixlore.dev>
References: <107395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107395#issuecomment-749537379
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails on darwin
```
Preprocessing library for apecs-physics-0.4.4..
Building library for apecs-physics-0.4.4..
[1 of 9] Compiling Apecs.Physics.Types ( src/Apecs/Physics/Types.hs, dist/build/Apecs/Physics/Types.o, dist/build/Apecs/Physics/Types.dyn_o )

src/Apecs/Physics/Types.hs:24:1: warning: [-Wunused-imports]
    The import of ‘Data.Monoid’ is redundant
      except perhaps to import instances from ‘Data.Monoid’
    To import instances alone, use: import Data.Monoid()
   |
24 | import           Data.Monoid               ((<>))
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
[2 of 9] Compiling Apecs.Physics.Space ( src/Apecs/Physics/Space.hs, dist/build/Apecs/Physics/Space.o, dist/build/Apecs/Physics/Space.dyn_o )

src/Apecs/Physics/Space.hs:19:1: warning: [-Wunused-imports]
    The import of ‘liftIO’
    from module ‘Control.Monad.IO.Class’ is redundant
   |
19 | import           Control.Monad.IO.Class (liftIO, MonadIO)
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

In file included from /private/tmp/nix-build-apecs-physics-0.4.4.drv-0/ghc65731_0/ghc_13.c:2:0: error:
    

In file included from Chipmunk2D/include/chipmunk/chipmunk.h:60:0: error:
    

Chipmunk2D/include/chipmunk/chipmunk_types.h:45:12: error:
     fatal error: 'ApplicationServices/ApplicationServices.h' file not found
                    #include <ApplicationServices/ApplicationServices.h>
                             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   |
45 |                 #include <ApplicationServices/ApplicationServices.h>
   |            ^
1 error generated.

<no location info>: error:
    `cc' failed in phase `C Compiler'. (Exit code: 1)
[5 of 9] Compiling Apecs.Physics.Geometry ( src/Apecs/Physics/Geometry.hs, dist/build/Apecs/Physics/Geometry.o, dist/build/Apecs/Physics/Geometry.dyn_o )
builder for '/nix/store/g9704wwzvl8iazs2wmim2r8wqb7xx3i5-apecs-physics-0.4.4.drv' failed with exit code 1
error: build of '/nix/store/g9704wwzvl8iazs2wmim2r8wqb7xx3i5-apecs-physics-0.4.4.drv', '/nix/store/knwc67mbs388ag01rdmqbjxz79ryhnfy-apecs-gloss-0.2.4.drv' failed
```
