From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/malloc: add back maybe unnecessary line
Date: Thu, 10 Aug 2023 01:11:01 +0000
Message-ID: <239206.c1672388038@nixpkgs.nixlore.dev>
In-Reply-To: <239206@nixpkgs.nixlore.dev>
References: <239206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239206#issuecomment-1672388038
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks evaluation and the CI also failed. Why was this merged? What is the reasoning behind this?

```
error:
       … while evaluating the attribute 'drvPath'

         at /home/fpletz/src/nixpkgs/lib/customisation.nix:222:7:

          221|     in commonAttrs // {
          222|       drvPath = assert condition; drv.drvPath;
             |       ^
          223|       outPath = assert condition; drv.outPath;

       … while calling the 'derivationStrict' builtin

         at //builtin/derivation.nix:9:12: (source not available)

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: The option `nodes.graphene-hardened.boot.kernel.sysctl."vm.max_map_count"' is defined multiple times while it's expected to be unique.

       Definition values:
       - In `/home/fpletz/src/nixpkgs/nixos/modules/config/malloc.nix': 1048576
       - In `/home/fpletz/src/nixpkgs/nixos/modules/config/sysctl.nix': 1048576
       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
```


Revert in #248247.
