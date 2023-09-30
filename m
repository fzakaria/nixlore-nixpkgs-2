From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jax: reenable pytest-xdist
Date: Sat, 30 Sep 2023 14:18:20 +0000
Message-ID: <258122.c1741776384@nixpkgs.nixlore.dev>
In-Reply-To: <258122@nixpkgs.nixlore.dev>
References: <258122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258122#issuecomment-1741776384
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is time to understand why it broke in the first place. It happend on both aarch64-linux and x86_64-linux in the same evaluation.

https://hydra.nixos.org/build/236085123
https://hydra.nixos.org/build/236077232

The related commit range is displayed in https://hydra.nixos.org/api/scmdiff?rev1=4fc8d8b9ace09c69ba791cb0615d54b1f1bb6053&type=git&branch=&rev2=e35dcc04a3853da485a396bdd332217d0ac9054f&uri=https%3A%2F%2Fgithub.com%2FNixOS%2Fnixpkgs.git.
```
$ git log --grep=jax 4fc8d8b9ace09c69ba791cb0615d54b1f1bb6053..e35dcc04a3853da485a396bdd332217d0ac9054f
commit 42efd8d7124b00e50aa7aafa6925118ce3afc74e
Merge: 21c1f3920a6d bddafba6a54a
Author: Samuel Ainsworth <skainsworth@gmail.com>
Date:   Thu Sep 21 17:40:08 2023 -0400

    Merge pull request #255992 from samuela/samuela/jax
    
    python3Packages.jax: remove pytest-xdist

commit bddafba6a54a4ea07428a6ff0713898f81b25cca (origin/samuela/jax)
Author: Samuel Ainsworth <skainsworth@gmail.com>
Date:   Mon Sep 18 17:48:17 2023 -0700

    python3Packages.jax: remove pytest-xdist
    
    This dependency has caused nothing but trouble for us since its introduction. It offers moderate test suite speedups, but at the cost of frequent OOM failures in CI, including Hydra and nixpkgs-upkeep. Furthermore, the test suite takes only 1.5 CPU-hrs, limiting xdist's utility.
```
My working theory is that without `pytest-xdist` things are conflicting within the same process, which leads to these crashes. The problem for us is, that upstream does not test without `pytest-xdist`, so we are on our own on this way.

The build failing on hydra was also already mentioned in https://github.com/NixOS/nixpkgs/pull/255992#issuecomment-1737115595, where ofborg didn't build the package due to `python3Packages.jax` not triggering the build, see https://github.com/NixOS/ofborg/issues/577. Please always reference the primary version we're currently using, e.g. `python310Packages` now, `python311Packages` soon.

Please accept the offer to migrate nixpkgs-upkeep to nix-community and let's revert bddafba6a54a4ea07428a6ff0713898f81b25cca.
