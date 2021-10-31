From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evaluation error blocking nixos-unstable
Date: Sun, 31 Oct 2021 08:10:50 +0000
Message-ID: <143937.c955656114@nixpkgs.nixlore.dev>
In-Reply-To: <143937@nixpkgs.nixlore.dev>
References: <143937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143937#issuecomment-955656114
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dang, hydra-eval-jobs is super slow and I gotta get some sleep. Here's where I'm at if someone else wants to pick it up:

```
git bisect start
# bad: [c713c5d261be7849dab40f4c635abde82eab2ffd] Merge pull request #143910 from jtojnar/gpaste
git bisect bad c713c5d261be7849dab40f4c635abde82eab2ffd
# good: [2deb07f3ac4eeb5de1c12c4ba2911a2eb1f6ed61] Merge pull request #143289 from TredwellGit/electron_13
git bisect good 2deb07f3ac4eeb5de1c12c4ba2911a2eb1f6ed61
# bad: [b96ab960d3a2ef371355f149327975799d41ed67] vtun: remove
git bisect bad b96ab960d3a2ef371355f149327975799d41ed67
# bad: [28f111989d54f0bf5b8ea145ad2b8aac6b3003d7] python38Packages.scikit-hep-testdata: 0.4.9 -> 0.4.10
git bisect bad 28f111989d54f0bf5b8ea145ad2b8aac6b3003d7
# bad: [eddbc253f4dbff3a7f80dc157126b142e11fe717] Merge pull request #143304 from sheeaza/patch-1
git bisect bad eddbc253f4dbff3a7f80dc157126b142e11fe717
# bad: [19e71dfa871977759b6a3eff7479e4a07e77038b] gromacs: 2020.4 -> 2021.3, cuda, mpi cleanups, performance tunings
git bisect bad 19e71dfa871977759b6a3eff7479e4a07e77038b
```
