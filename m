From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sqlparse: add some key reverse-dependencies to `passthru.tests`
Date: Fri, 29 Sep 2023 00:21:58 +0000
Message-ID: <229186.c1740152233@nixpkgs.nixlore.dev>
In-Reply-To: <229186@nixpkgs.nixlore.dev>
References: <229186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229186#issuecomment-1740152233
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke eval on staging-next (#257792), likely because `pgadmin` throws on python3.11

```
       error: evaluation aborted with the following error message: 'Function called without required argument "pgadmin" at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-2/pkgs/development/python-modules/sqlparse/default.nix:13, did you mean "ngadmin", "pgadmin4" or "gamin"?'
```

```
❯ nom-build -A pgadmin
error:
       … while evaluating the attribute 'drvPath'

         at /home/hexa/git/nixos/staging-next/lib/customisation.nix:222:7:

          221|     in commonAttrs // {
          222|       drvPath = assert condition; drv.drvPath;
             |       ^
          223|       outPath = assert condition; drv.outPath;

       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: pony-0.7.16 not supported for interpreter python3.11
