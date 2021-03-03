From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.setuptools-rust: cleanup, add pythonImportsCheck
Date: Wed, 03 Mar 2021 23:20:13 +0000
Message-ID: <115009.c790144360@nixpkgs.nixlore.dev>
In-Reply-To: <115009@nixpkgs.nixlore.dev>
References: <115009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115009#issuecomment-790144360
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the build of multiple dependencies of pandoc:

```
[...]
  setupCompilerEnvironmentPhase
  Build with /nix/store/fbffvqdwgprgfjrp6yfwqihpgp2dqf16-ghc-8.10.4.
  ghc-pkg: "the input" (line 1, column 1):
  unexpected character in input '\NUL'
  expecting field or section name

  builder for '/nix/store/plxrcb901d9c5nsi89zsd9pg4zp9xdn0-tree-diff-0.1.drv' failed with exit code 1
```

```
[...]
          depends bytestring-0.10.12.0
          depends optparse-applicative-0.15.1.0-1NlWv7wr2aM4qnx27SYgil
  CallStack (from HasCallStack):
    dieNoWrap, called at libraries/Cabal/Cabal/Distribution/Utils/LogProgress.hs:61:9 in Cabal-3.2.1.0:Distribution.Utils.LogProgress
  Error:
      The following packages are broken because other packages they depend on are missing. These broken packages must be rebuilt before they can be used.
  installed package aeson-1.5.6.0 is broken due to missing package time-compat-1.9.5-I1tHGrNfoIT6zPhkHvFW8y
  installed package quickcheck-instances-0.3.25.2 is broken due to missing package time-compat-1.9.5-I1tHGrNfoIT6zPhkHvFW8y

  builder for '/nix/store/f7msjndps86nxisa9llp1dhqx7g27hdb-aeson-diff-1.1.0.9.drv' failed with exit code 1
```

```
[...]
  setupCompilerEnvironmentPhase
  Build with /nix/store/fbffvqdwgprgfjrp6yfwqihpgp2dqf16-ghc-8.10.4.
  ghc-pkg: "the input" (line 1, column 1):
  unexpected character in input '\NUL'
  expecting field or section name

  builder for '/nix/store/c3xwaw1sl9hwg4sqpv5saj814qs2xr10-microlens-aeson-2.3.1.drv' failed with exit code 1
```

I'm not sure if they are exposed in the top-level attribute set.
