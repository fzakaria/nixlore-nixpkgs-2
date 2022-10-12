From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/testing: Fix release.nix tests evaluation
Date: Wed, 12 Oct 2022 15:00:42 +0000
Message-ID: <193485.c1276325061@nixpkgs.nixlore.dev>
In-Reply-To: <193485@nixpkgs.nixlore.dev>
References: <193485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193485#issuecomment-1276325061
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that this change, or perhaps one of the several recent related changes to testing, have broken the ability to use the NixOS Python testing framework from third-party sources when combined with `recurseForDerivations`. 

For example, I rigged up this convenience function when we switched our nixpkgs overlay project to a flake. It allows you to point to a directory full of NixOS Python tests to create an attrset from them:

https://github.com/hackworthltd/hacknix/blob/479e37c977a16c8991cdaa060aa90e77d732b6a8/nix/overlays/114-lib-testing.nix#L5

Then, in our flake's `hydraJobs` attribute, we add the attrset to `hydraJobs.tests` (nested):

https://github.com/hackworthltd/hacknix/blob/ed730b35040f293d06dbb402f552c3b1faacdb0a/flake.nix#L348

Finally, we use another little hack I wrote so that you can run `nix-instantitate -A ciJobs` and get Hydra-like recursive evaluation of the entire nested `hydraJobs` attrset:

https://github.com/hackworthltd/hacknix/blob/ed730b35040f293d06dbb402f552c3b1faacdb0a/flake.nix#L406
https://github.com/hackworthltd/hacknix/blob/74c9287d2ad90c9b86e6e71e4d1985b2b2e0f048/nix/overlays/113-lib-flakes.nix#L100

(@roberth, I think I cribbed the `recurseIntoHydraJobs` from something similar you wrote for Hercules.)

Anyway, this used to work fine, but now, when it evaluates the Python test attrset, it blows up:

```
 nix-instantiate -A ciJobs --dry-run --show-trace                                                                           ~/git/hacknix
trace: warning: system.stateVersion is not set, defaulting to 22.11. Read why this matters on https://nixos.org/manual/nixos/stable/options.html#opt-system.stateVersion.
trace: warning: system.stateVersion is not set, defaulting to 22.11. Read why this matters on https://nixos.org/manual/nixos/stable/options.html#opt-system.stateVersion.
error: Please be informed that this pseudo-package is not the only part of
       Nixpkgs that fails to evaluate. You should not evaluate entire Nixpkgs
       without some special measures to handle failing packages, like those taken
       by Hydra.


       … while evaluating the attribute 'AAAAAASomeThingsFailToEvaluate'

       at /nix/store/p56cgddkmqqms9srh36w3kna9yrp5dvc-source/pkgs/top-level/all-packages.nix:108:3:

          107|   ### Evaluating the entire Nixpkgs naively will fail, make failure fast
          108|   AAAAAASomeThingsFailToEvaluate = throw ''
             |   ^
          109|     Please be informed that this pseudo-package is not the only part of
```

Granted, it's not the most elegant Nix code I've ever written, but it did do the job. I'm not exactly sure why this is happening all of a sudden, but it seems to have something to do with the nested test derivations returning more attributes than they used to, or something like that?

For reference this is showing up with e0ed589d7422c1d7a1bdd1e81289e2428c6ec2a3. The last known-good `nixpkgs` pin is 8ba120420fbdd9bd35b3a5366fa0206d8c99ade3.
