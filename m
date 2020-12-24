From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydicom: 2.1.1 -> 2.1.2
Date: Thu, 24 Dec 2020 23:18:27 +0000
Message-ID: <107550.c751129019@nixpkgs.nixlore.dev>
In-Reply-To: <107550@nixpkgs.nixlore.dev>
References: <107550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107550#issuecomment-751129019
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only problem is with nitime but it's not because of Pydicom.

```
❯ nix-shell -p nixpkgs-review --run "nixpkgs-review pr 107550"                                                                                                
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/107550/head:refs/nixpkgs-review/1
remote: Enumerating objects: 26, done.
remote: Counting objects: 100% (26/26), done.
remote: Compressing objects: 100% (10/10), done.
remote: Total 31 (delta 17), reused 18 (delta 16), pack-reused 5
Unpacking objects: 100% (31/31), 52.75 KiB | 412.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   a4d86d5425b..ae46445e624  master                -> refs/nixpkgs-review/0
   e78a2d39f0e..d27486656c3  refs/pull/107550/head -> refs/nixpkgs-review/1
$ git worktree add /home/thiago/.cache/nixpkgs-review/pr-107550/nixpkgs ae46445e62484b06e8e61acea54fda3e43a08252
Preparing worktree (detached HEAD ae46445e624)
HEAD is now at ae46445e624 Merge pull request #107540 from flokli/websocketpp-fix-cross
$ nix-env -f /home/thiago/.cache/nixpkgs-review/pr-107550/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit d27486656c3ac589a68492d78d933e2b51fc86e8
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/thiago/.cache/nixpkgs-review/pr-107550/nixpkgs -qaP --xml --out-path --show-trace --meta
24 packages updated:
python3.7-dcmstack python3.7-dicom2nifti python3.7-dipy python3.7-heudiconv python3.7-nibabel python3.7-nilearn python3.7-nipy python3.7-nipype python3.7-nitime python3.7-pybids python37Packages.pydicom (2.1.1 → 2.1.2) python3.8-dicom2nifti python3.8-dipy python3.8-nibabel python3.8-nilearn python3.8-nipy python3.8-nipype python3.8-pybids python38Packages.pydicom (2.1.1 → 2.1.2) python3.9-dicom2nifti python3.9-dipy python3.9-nibabel python3.9-nipy python39Packages.pydicom (2.1.1 → 2.1.2)

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/thiago/.cache/nixpkgs-review/pr-107550/build.nix
error: --- Error --- nix-daemon
builder for '/nix/store/s1fly98c55djaa0ynifdmsxm19xkzm5m-python3.7-nitime-0.8.1.drv' failed with exit code 1; last 10 log lines:
      format='%.2f')
  
  nitime/tests/test_viz.py::test_drawmatrix_channels
    /build/nitime-0.8.1/nitime/viz.py:351: MatplotlibDeprecationWarning: The 'norm' parameter to Colorbar has no effect because it is overridden by the mappable; it is deprecated since 3.3 and will be removed two minor releases later.
      format='%.2f')
  
  -- Docs: https://docs.pytest.org/en/stable/warnings.html
  =========================== short test summary info ============================
  FAILED nitime/tests/test_utils.py::test_detect_lines - AssertionError: Harmon...
  ================== 1 failed, 67 passed, 7 warnings in 24.54s ===================
error: --- Error ----------------------------------------------------------------------------------------------------------------------------------------- nix
1 dependencies of derivation '/nix/store/q6y6ka8imn6lqvxsa26xsxsym7mc3vwn-env.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/107550

1 package failed to build:
python37Packages.nitime

23 packages built:
python37Packages.dcmstack python37Packages.dicom2nifti python37Packages.dipy python37Packages.heudiconv python37Packages.nibabel python37Packages.nilearn python37Packages.nipy python37Packages.nipype python37Packages.pybids python37Packages.pydicom python38Packages.dicom2nifti python38Packages.dipy python38Packages.nibabel python38Packages.nilearn python38Packages.nipy python38Packages.nipype python38Packages.pybids python38Packages.pydicom python39Packages.dicom2nifti python39Packages.dipy python39Packages.nibabel python39Packages.nipy python39Packages.pydicom
```
