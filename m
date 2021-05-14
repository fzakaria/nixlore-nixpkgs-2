From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: mark linux-only packages
Date: Fri, 14 May 2021 18:55:32 +0000
Message-ID: <122806.c841438352@nixpkgs.nixlore.dev>
In-Reply-To: <122806@nixpkgs.nixlore.dev>
References: <122806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122806#issuecomment-841438352
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a version that lists these in the YAML just for `x86_64-darwin`, which should be enough for Hydra.

I cannot test it, though, because `regenerate-hackage-packages.sh` fails:

```
maintainers/scripts/haskell/regenerate-hackage-packages.sh: line 19: warning: setlocale: LC_ALL: cannot change locale (C.UTF-8): No such file or directory
Starting hackage2nix to regenerate pkgs/development/haskell-modules/hackage-packages.nix ...
hackage2nix: constraint cassava ==0.5.2.0 cannot be resolved in Hackage
This could be due the package being missing in the hackage directory
or the file system not being case sensitive.

CallStack (from HasCallStack):
  error, called at hackage2nix/Main.hs:205:34 in main:Main
hackage2nix: thread blocked indefinitely in an MVar operation
```

I created a case-sensitive APFS volume for this, so that should not be the problem. I also don't believe the LC_ALL setting is the cause, though it may be a separate issue. (Seems like `C.UTF-8` doesn't exist on Darwin. I have the same issue in #122634. I tried with `en_US.UTF_8`, no dice.)
