From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: 1.20.6+k3s1 -> 1.21.0+k3s1
Date: Tue, 11 May 2021 01:56:36 +0000
Message-ID: <122514.c837632947@nixpkgs.nixlore.dev>
In-Reply-To: <122514@nixpkgs.nixlore.dev>
References: <122514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122514#issuecomment-837632947
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Investigating the hash mismatch. IRC to the rescue:
```
.:superherointj:. Hello. My PR has failed on hydra, but it works here on aarch64 (at aarch64). This is odd. Seems a cache issue: https://github.com/NixOS/nixpkgs/pull/122514
<samueldr> superherointj: just saying, as long as it's not merged it's not being sent over to hydra
.:samueldr:. there's a Details link on the line with the failure
.:samueldr:. gives me this: https://github.com/NixOS/nixpkgs/pull/122514/checks?check_run_id=2551223263
.:samueldr:. >> hash mismatch in fixed-output derivation
.:superherointj:. Yes, but how come that?
.:samueldr:. `leaveDotGit = true;` could be the culprit
.:samueldr:. it is known to be not-really-fixed-actually
.:samueldr:. given it also fails on x86_64 with a hash mismatch, there is likely to be a hash mismatch here
.:clever:. once the x86 hydra builds that, the tainted x86-based $out will be in the public cache, and the aarch64 builders will just fetch it, and mask the problem
.:samueldr:. clever: probably irrelevant though
.:clever:. ah, it could also be version related, or even time related
.:samueldr:. but yes, that's how leaveDotGit looks like it works in the end
.:samueldr:. by luck the derivation has been saved in the cache
.:superherointj:. Will attempt to replace fetchgit with fetchFromGitHub. It should work, right?
.:samueldr:. not if it uses `leaveDotGit`
.:samueldr:. fetchFromGitHub with `leaveDotGit` ends up using `fetchGit`
.:superherointj:. Why 'leaveDotGit' is there?
.:superherointj:. I did not add it myself. It was already there.
.:samueldr:. >>      leaveDotGit = true; # ./scripts/version.sh depends on git
.:samueldr:. so I guess scripts/version.sh (in k3s?) uses it
.:clever:. read version.sh, and figure out how its querying the version
.:samueldr:. generally it is advised to work around such issues by replacing the scripts, or patching the scripts
.:clever:. is there a way to override it without .git?
.:clever:. or patching
.:samueldr:. (yeah, too rarely they allow "just" passing the information along :))
.:samueldr:. might not even be needed (anymore?) https://github.com/k3s-io/k3s/blob/02a5bee62f5d7a0811a6a9401fc9ff5b1399c0bc/scripts/version.sh#L10-L23
.:samueldr:. yeah, it wasn't always there: https://github.com/k3s-io/k3s/commit/456962b2b83e1072d334ff1cf2842cd69ede92b9#diff-d9002f82f23cc9b3c1545ec7d5ddfc3911aec8ba24d4e3d21c73f40355da2a16
<samueldr> superherointj: try without leaveDotGit, and with fetchFromGitHub
.:clever:. if .git is missing, it wil default to DRONE_COMMIT and DRONE_TAG i think
.:clever:. so if nix sets those 2 vars, it will still report the version it was built from

<euank> superherointj: thanks for making that PR btw! I've wanted to get rid of the leaveDotGit for ages on that, and just never had the time.
.:euank:. The non-deterministic hash has hit me before, and I figured we'd end up patching the `git` dependency out of scripts eventually. Happy to help with that if you want
.:superherointj:. euank, I would appreciate your help on this. If you suggest the needed changes on the PR, that can speed up things.
.:euank:. I'll give it a look in a bit
.:euank:. One more silly idea I've thought about before is making a sorta "mock git" wrapper, which is added to the path as git and can respond to things like `git rev-parse HEAD` or `git describe` correctly for the current commit.
.:euank:. That seems like it could be a more generic way to solve this problem than patching out build scripts that use 'git' just to check what tag you're building etc.
.:euank:. But for each individual build, it seems much easier to just patch the build process itself, and that's probably the "more correct" thing to do anyway. I think updating the build to not depend on git is the right thing here too.
.:euank:. Just sorta throwing the "mock git wrapper" idea out there in case someone else has either thought about it before, or built it
```
