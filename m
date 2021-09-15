From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix flake not working in git repository with LFS
Date: Wed, 15 Sep 2021 14:54:04 +0000
Message-ID: <137998.c920093592@nixpkgs.nixlore.dev>
In-Reply-To: <137998@nixpkgs.nixlore.dev>
References: <137998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137998#issuecomment-920093592
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
git bisect log
git bisect start
# good: [47e96bb533f8cacc171bec9b688b134de31a48a9] Merge pull request #5082 from manveru/fix-git-init-race
git bisect good 47e96bb533f8cacc171bec9b688b134de31a48a9
# bad: [3c56f62093601143838af923195f630d8ffae2d4] Merge pull request #5225 from ncfavier/patch-1
git bisect bad 3c56f62093601143838af923195f630d8ffae2d4
# good: [323cafcb4ec632881c297f9b3004ea7fb07b678f] Merge pull request #5191 from hercules-ci/evalstate-lifetime-hygiene
git bisect good 323cafcb4ec632881c297f9b3004ea7fb07b678f
# good: [7ee639f9db987a442fdf3820d3681a77b2ee1688] Merge pull request #5066 from Radvendii/master
git bisect good 7ee639f9db987a442fdf3820d3681a77b2ee1688
# good: [a4d02d100afba729b09c43ee19f2398c529dc904] Merge pull request #5204 from lucc/patch-1
git bisect good a4d02d100afba729b09c43ee19f2398c529dc904
# good: [90b2dd570cbd8313a8cf45b3cf66ddef2bb06e07] Add FIXME
git bisect good 90b2dd570cbd8313a8cf45b3cf66ddef2bb06e07
# bad: [6678e98411cd3bfe8143a4ba1b35d1451babce32] Merge pull request #4922 from nrdxp/default-submodules
git bisect bad 6678e98411cd3bfe8143a4ba1b35d1451babce32
# skip: [769ca4e26d973660756de85b51efdb7fc36a00fd] libfetchers/git: fetch submodules by default
git bisect skip 769ca4e26d973660756de85b51efdb7fc36a00fd
# only skipped commits left to test
# possible first bad commit: [6678e98411cd3bfe8143a4ba1b35d1451babce32] Merge pull request #4922 from nrdxp/default-submodules
# possible first bad commit: [769ca4e26d973660756de85b51efdb7fc36a00fd] libfetchers/git: fetch submodules by default
```
```bash
git revert 769ca4e26d973660756de85b51efdb7fc36a00fd
```
https://github.com/NixOS/nix/commit/769ca4e26d973660756de85b51efdb7fc36a00fd Really seems to be the problem.
@laikq You could probably revert that commit for now to get this to work. But for long-term fixes see the discussion in the referenced issue.

Edit: @laikq If it's just that .tar.gz file you could probably also fetch it with nix directly and not use lfs at all.
