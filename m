From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.buildPackages.haskell.compiler.ghc96 fail to build
Date: Tue, 04 Jun 2024 13:54:39 +0000
Message-ID: <208959.c2147601839@nixpkgs.nixlore.dev>
In-Reply-To: <208959@nixpkgs.nixlore.dev>
References: <208959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208959#issuecomment-2147601839
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While we're working on fixing this in #317175, you can work around this problem like this:
```
                  ghc.override {
                    # To make sure that executables that need template
                    # haskell can be linked statically.
                    enableRelocatedStaticLibs = true;
                    enableShared = false;
                    enableDwarf = false;
                    # Until https://github.com/NixOS/nixpkgs/pull/317175
                    srcOnly = args: pkgs.srcOnly (args // {
                      patches = (args.patches or [ ]) ++ [
                        (final.fetchpatch {
                          url = "https://gitlab.haskell.org/ghc/ghc/-/commit/1bb24432ff77e11a0340a7d8586e151e15bba2a1.diff";
                          hash = "sha256-MpvTmFFsNiPDoOp9BhZyWeapeibQ77zgEV+xzZ1UAXs=";
                        })
                      ];
                    });
                  }
```
