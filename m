From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydicom: 2.1.1 -> 2.1.2
Date: Fri, 01 Jan 2021 21:57:17 +0000
Message-ID: <107550.c753390193@nixpkgs.nixlore.dev>
In-Reply-To: <107550@nixpkgs.nixlore.dev>
References: <107550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107550#issuecomment-753390193
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased to the master after the merge of the PR that fixes `cfn-lint`, now everything is building correctly:

```
❯ nix-shell -p nixpkgs-review --run "nixpkgs-review pr 107550"                                                                                                             
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/107550/head:refs/nixpkgs-review/1
From https://github.com/NixOS/nixpkgs
   5a214b6b687..f0e774407c3  master                -> refs/nixpkgs-review/0
 + bf3a52ae0a7...4553efaedd2 refs/pull/107550/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/thiago/.cache/nixpkgs-review/pr-107550-3/nixpkgs f0e774407c3ce6ac41d79a5a564a9265b6efc600
Preparing worktree (detached HEAD f0e774407c3)
HEAD is now at f0e774407c3 Merge pull request #108141 from AndersonTorres/update-wio
$ nix-env -f /home/thiago/.cache/nixpkgs-review/pr-107550-3/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 4553efaedd2e0f209daa75eca77559eca8b2099d
Updating f0e774407c3..4553efaedd2
Fast-forward
 pkgs/development/python-modules/pydicom/default.nix | 48 +++++++++++++++++++++++++++++++++++++-----------
 1 file changed, 37 insertions(+), 11 deletions(-)
$ nix-env -f /home/thiago/.cache/nixpkgs-review/pr-107550-3/nixpkgs -qaP --xml --out-path --show-trace --meta
24 packages updated:
python3.7-dcmstack python3.7-dicom2nifti python3.7-dipy python3.7-heudiconv python3.7-nibabel python3.7-nilearn python3.7-nipy python3.7-nipype python3.7-nitime python3.7-pybids python37Packages.pydicom (2.1.1 → 2.1.2) python3.8-dicom2nifti python3.8-dipy python3.8-nibabel python3.8-nilearn python3.8-nipy python3.8-nipype python3.8-pybids python38Packages.pydicom (2.1.1 → 2.1.2) python3.9-dicom2nifti python3.9-dipy python3.9-nibabel python3.9-nipy python39Packages.pydicom (2.1.1 → 2.1.2)

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/thiago/.cache/nixpkgs-review/pr-107550-3/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/107550

24 packages built:
python37Packages.dcmstack python37Packages.dicom2nifti python37Packages.dipy python37Packages.heudiconv python37Packages.nibabel python37Packages.nilearn python37Packages.nipy python37Packages.nipype python37Packages.nitime python37Packages.pybids python37Packages.pydicom python38Packages.dicom2nifti python38Packages.dipy python38Packages.nibabel python38Packages.nilearn python38Packages.nipy python38Packages.nipype python38Packages.pybids python38Packages.pydicom python39Packages.dicom2nifti python39Packages.dipy python39Packages.nibabel python39Packages.nipy python39Packages.pydicom

$ nix-shell /home/thiago/.cache/nixpkgs-review/pr-107550-3/shell.nix
```
