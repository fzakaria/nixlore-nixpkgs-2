From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Sun, 03 Apr 2022 14:51:45 +0000
Message-ID: <167016.c1086885019@nixpkgs.nixlore.dev>
In-Reply-To: <167016@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#issuecomment-1086885019
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IIUC, the scope of the PR at hand is specifically to split cudatoolkit into smaller packages.

This PR packages all the cudatoolkit parts in small packages. Some packages will need to be fixed with overrides. Try e.g.
```sh
$ NIXPKGS_ALLOW_UNFREE=1 nix-build -A cudaToolkitPackages.libcusolver
```

> This necessarily affects the interface too, so maybe it would be easier to discuss the draft in detail, if you gave an introduction in terms of what API we're going to have when this is merged, and where would we push the interface next?

> In particular, how do you see (now and in the following PRs) the downstream derivations should consume cuda-related pieces; how does a maintainer handle a derivation in a package set that suddenly requires a custom combination of cuda packages; how does the end-user achieve the same in an overlay?

A package needing one or more Cuda packages has as parameter `cudaToolkitPackages` and then in the `buildInputs` you do something like 
```nix
buildInputs = ... ++ (with cudaToolkitPackages; [ cudnn ]);
```
