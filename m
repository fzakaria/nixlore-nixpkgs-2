From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix build for `openai-hs`
Date: Fri, 31 Mar 2023 21:11:33 +0000
Message-ID: <223590.c1492612123@nixpkgs.nixlore.dev>
In-Reply-To: <223590@nixpkgs.nixlore.dev>
References: <223590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223590#issuecomment-1492612123
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, i tried that but it fails with:
```ShellSession
$ maintainers/scripts/haskell/regenerate-hackage-packages.sh
maintainers/scripts/haskell/regenerate-hackage-packages.sh: line 24: warning: setlocale: LC_ALL: cannot change locale (C.UTF-8): No such file or directory
Obtaining Hackage data
Generating compiler configuration
Starting hackage2nix to regenerate pkgs/development/haskell-modules/hackage-packages.nix ...
hackage2nix: constraint doctest >=0.18 && <0.19 cannot be resolved in Hackage
This could be due the package being missing in the hackage directory
or the file system not being case sensitive.

CallStack (from HasCallStack):
  error, called at hackage2nix/Main.hs:203:34 in main:Main
hackage2nix: thread blocked indefinitely in an MVar operation
```
… so i went ahead and made the modification manually
