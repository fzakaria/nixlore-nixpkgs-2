From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.buildPackages.haskell.compiler.ghc96 fail to build
Date: Mon, 03 Jun 2024 16:23:16 +0000
Message-ID: <208959.c2145635151@nixpkgs.nixlore.dev>
In-Reply-To: <208959@nixpkgs.nixlore.dev>
References: <208959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208959#issuecomment-2145635151
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that this works and does what I want, but I have no idea why:

```
pkgsMusl.ghc.override
                  {
                    # To make sure that executables that need template
                    # haskell can be linked statically.
                    enableRelocatedStaticLibs = true;
                    # We can't turn this to false because this build is broken for ghc 9.6.5.
                    # You can turn this to false, as is supposed to, once this issue is fixed:
                    # https://github.com/NixOS/nixpkgs/issues/316850#issuecomment-2144824536
                    # or once ghc is upgraded
                    enableShared = true;
                    # In order to not get undefined references to elf_strptr, elf_rawdata etc,
                    # as a result of the above we need to turn this to false:
                    enableDwarf = false;
                  }
```

Edit: Actually that doesn't work when using template haskell so I still need a real fix.
