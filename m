From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix isabelle on darwin
Date: Thu, 23 Jun 2022 21:34:36 +0000
Message-ID: <178731.c1164901852@nixpkgs.nixlore.dev>
In-Reply-To: <178731@nixpkgs.nixlore.dev>
References: <178731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178731#issuecomment-1164901852
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this fix `gcc49`? On x86_64-darwin I get:
```
error: builder for '/nix/store/dnlpjry9kag02ypb4pbp05r3xdqh4ar5-gcc-4.9.4.drv' failed with exit code 2;
       last 10 log lines:
       > checking whether ln -s works... yes
       > checking for x86_64-apple-darwin-gcc... /private/tmp/nix-build-gcc-4.9.4.drv-1/build/./gcc/xgcc -B/private/tmp/nix-build-gcc-4.9.4.drv-1/build/./gcc/ -O2 -I/nix/store/lggc04r544prygg2grxkxn0lvk4n3p39-Libsystem-1238.60.2/include -B/nix/store/lggc04r544prygg2grxkxn0lvk4n3p39-Libsystem-1238.60.2/lib/ -idirafter /nix/store/lggc04r544prygg2grxkxn0lvk4n3p39-Libsystem-1238.60.2/include -idirafter /nix/store/sdn87rkfbw2lgbrlbdcps4napx41bsh4-gcc-11.2.0/lib/gcc/x86_64-apple-darwin/11.2.0/include-fixed -Wl,-rpath,/nix/store/rrbknqy201sja4llh2h96bx0k2ym1fc5-gcc-4.9.4/lib -Wl,-L/nix/store/lggc04r544prygg2grxkxn0lvk4n3p39-Libsystem-1238.60.2/lib -Wl,-rpath -Wl,/nix/store/lggc04r544prygg2grxkxn0lvk4n3p39-Libsystem-1238.60.2/lib -Wl,-L/nix/store/lggc04r544prygg2grxkxn0lvk4n3p39-Libsystem-1238.60.2/lib -Wl,-arch -Wl,x86_64
       > checking for suffix of object files... configure: error: in `/private/tmp/nix-build-gcc-4.9.4.drv-1/build/x86_64-apple-darwin/libgcc':
       > configure: error: cannot compute suffix of object files: cannot compile
       > See `config.log' for more details.
       > make[2]: *** [Makefile:13363: configure-stage1-target-libgcc] Error 1
       > make[2]: Leaving directory '/private/tmp/nix-build-gcc-4.9.4.drv-1/build'
       > make[1]: *** [Makefile:17844: stage1-bubble] Error 2
       > make[1]: Leaving directory '/private/tmp/nix-build-gcc-4.9.4.drv-1/build'
       > make: *** [Makefile:18149: bootstrap] Error 2
       For full logs, run 'nix log /nix/store/dnlpjry9kag02ypb4pbp05r3xdqh4ar5-gcc-4.9.4.drv'
```
