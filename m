From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [haskell-updates] Packages fail with a linker error on darwin
Date: Sun, 02 Jan 2022 21:28:42 +0000
Message-ID: <152859.c1003778161@nixpkgs.nixlore.dev>
In-Reply-To: <152859@nixpkgs.nixlore.dev>
References: <152859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152859#issuecomment-1003778161
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, maybe there is a more general bug, because the same goes for haskell-language-server on darwin.

```
[1 of 4] Compiling Ide.Plugin.Example ( plugins/default/src/Ide/Plugin/Example.hs, dist/build/haskell-language-server/haskell-language-server-tmp/Ide/Plugin/Example.o )
[2 of 4] Compiling Ide.Plugin.Example2 ( plugins/default/src/Ide/Plugin/Example2.hs, dist/build/haskell-language-server/haskell-language-server-tmp/Ide/Plugin/Example2.o )
[3 of 4] Compiling Plugins          ( exe/Plugins.hs, dist/build/haskell-language-server/haskell-language-server-tmp/Plugins.o )
[4 of 4] Compiling Main             ( exe/Main.hs, dist/build/haskell-language-server/haskell-language-server-tmp/Main.o )
Linking dist/build/haskell-language-server/haskell-language-server ...
ld: in /nix/store/hq1wbhqdry0rib3filcxa8x243pcpg0p-hls-splice-plugin-1.0.0.6/lib/ghc-8.8.4/x86_64-osx-ghc-8.8.4/hls-splice-plugin-1.0.0.6-AXEoOJEV5eK4sh5zVcb0Ss/libHShls-splice-plugin-1.0.0.6-AXEoOJEV5eK4sh5zVcb0Ss.a(Splice.o), malformed nlist string offset
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
`cc' failed in phase `Linker'. (Exit code: 1)
error: builder for '/nix/store/l57k0n5i41yvxryjqpbhx153c35dsm9w-haskell-language-server-1.5.1.0.drv' failed with exit code 1;
       last 10 log lines:
       > Preprocessing executable 'haskell-language-server' for haskell-language-server-1.5.1.0..
       > Building executable 'haskell-language-server' for haskell-language-server-1.5.1.0..
       > [1 of 4] Compiling Ide.Plugin.Example ( plugins/default/src/Ide/Plugin/Example.hs, dist/build/haskell-language-server/haskell-language-server-tmp/Ide/Plugin/Example.o )
       > [2 of 4] Compiling Ide.Plugin.Example2 ( plugins/default/src/Ide/Plugin/Example2.hs, dist/build/haskell-language-server/haskell-language-server-tmp/Ide/Plugin/Example2.o )
       > [3 of 4] Compiling Plugins          ( exe/Plugins.hs, dist/build/haskell-language-server/haskell-language-server-tmp/Plugins.o )
       > [4 of 4] Compiling Main             ( exe/Main.hs, dist/build/haskell-language-server/haskell-language-server-tmp/Main.o )
       > Linking dist/build/haskell-language-server/haskell-language-server ...
       > ld: in /nix/store/hq1wbhqdry0rib3filcxa8x243pcpg0p-hls-splice-plugin-1.0.0.6/lib/ghc-8.8.4/x86_64-osx-ghc-8.8.4/hls-splice-plugin-1.0.0.6-AXEoOJEV5eK4sh5zVcb0Ss/libHShls-splice-plugin-1.0.0.6-AXEoOJEV5eK4sh5zVcb0Ss.a(Splice.o), malformed nlist string offset
       > clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
       > `cc' failed in phase `Linker'. (Exit code: 1)

```
