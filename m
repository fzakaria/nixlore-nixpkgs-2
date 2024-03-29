From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell.compiler.ghc*: fix cross-built native GHC
Date: Fri, 29 Mar 2024 20:13:38 +0000
Message-ID: <243619.c2027693897@nixpkgs.nixlore.dev>
In-Reply-To: <243619@nixpkgs.nixlore.dev>
References: <243619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243619#issuecomment-2027693897
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, there are x86_64 specific store paths leaking into the result.

Ouch, that is correct. ~~Fortunately, it is possible to work around those issues by ensuring that you have a suitable LLVM in your `PATH`.~~ Still not an issue, but this explanation is wrong; [here's why](https://github.com/NixOS/nixpkgs/pull/243619#issuecomment-2027712813).

```
[nixos@nixos:~/system]$ /etc/nixos/boot/ghc-8.10.7/bin/ghc --info
 ,("LLVM llc command","/nix/store/ivvw5czh7yl0flc3q0hi45v7hqfqirww-llvm-12.0.1/bin/llc")
 ,("LLVM opt command","/nix/store/ivvw5czh7yl0flc3q0hi45v7hqfqirww-llvm-12.0.1/bin/opt")

[nixos@nixos:~/system]$ /nix/store/ivvw5czh7yl0flc3q0hi45v7hqfqirww-llvm-12.0.1/bin/llc --version
-bash: /nix/store/ivvw5czh7yl0flc3q0hi45v7hqfqirww-llvm-12.0.1/bin/llc: cannot execute binary file: Exec format error

[nixos@nixos:~/system]$ ghc --info | grep -e llvm
 ,("LLVM llc command","/nix/store/3x5fkjh20mcf4lhs0ji297x8avlj81py-llvm-12.0.1/bin/llc")
 ,("LLVM opt command","/nix/store/3x5fkjh20mcf4lhs0ji297x8avlj81py-llvm-12.0.1/bin/opt")

[nixos@nixos:~/system]$ export PATH=/nix/store/3x5fkjh20mcf4lhs0ji297x8avlj81py-llvm-12.0.1/bin:$PATH

[nixos@nixos:~]$ cd ~/ghc-test/

[nixos@nixos:~/ghc-test]$ /etc/nixos/boot/ghc-8.10.7/bin/ghc Hello.hs
[1 of 1] Compiling Main             ( Hello.hs, Hello.o )
Linking Hello ...

[nixos@nixos:~/ghc-test]$ ./Hello
Hello, world!
```

I can't remember why I didn't fix that when I first wrote the PR, so I'll look into it.
