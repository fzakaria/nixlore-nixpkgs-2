From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add scipy and pyyaml to FreeCAD, fix vtk8 build on gcc10
Date: Sun, 10 Jan 2021 21:51:36 +0000
Message-ID: <108424.c757550141@nixpkgs.nixlore.dev>
In-Reply-To: <108424@nixpkgs.nixlore.dev>
References: <108424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108424#issuecomment-757550141
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only package  not building is `pcl` because it's marked as broken.

```
❯ nix-shell -p nixpkgs-review --run "nixpkgs-review pr 108424"                                                                                              
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/108424/head:refs/nixpkgs-review/1
remote: Enumerating objects: 834, done.
remote: Counting objects: 100% (834/834), done.
remote: Compressing objects: 100% (14/14), done.
remote: Total 1324 (delta 823), reused 821 (delta 820), pack-reused 490
Receiving objects: 100% (1324/1324), 956.37 KiB | 1.48 MiB/s, done.
Resolving deltas: 100% (978/978), completed with 355 local objects.
From https://github.com/NixOS/nixpkgs
   4b0a2ac72ca..4d0a146f692  master                -> refs/nixpkgs-review/0
 + 4cd39c9c149...7305c0af96b refs/pull/108424/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/thiago/.cache/nixpkgs-review/pr-108424-2/nixpkgs 4d0a146f69298aa2b943cd6cf4cd676a72b61c70
Preparing worktree (detached HEAD 4d0a146f692)
HEAD is now at 4d0a146f692 Merge pull request #108905 from marsam/update-flexget
$ git merge --no-commit 7305c0af96b44a458a682a755e8b1894e888284a
Automatic merge went well; stopped before committing as requested
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/thiago/.cache/nixpkgs-review/pr-108424-2/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/108424

1 package marked as broken and skipped:
pcl

53 packages built:
ants appcsxcad c3d cq-editor csxcad elastix ezminc freecad gdcm horizon-eda inkcut inkscape-extensions.inkcut itk itk4 libsForQt5.qcsxcad libsForQt512.qcsxcad libsForQt514.qcsxcad mirtk mrtrix opencascade openems python37Packages.cadquery python37Packages.dicom2nifti python37Packages.enamlx python37Packages.gdcm python37Packages.mayavi python37Packages.python-csxcad python37Packages.python-openems python37Packages.pythonocc-core python37Packages.vtk python37Packages.vtk_8 python38Packages.dicom2nifti python38Packages.enamlx python38Packages.gdcm python38Packages.mayavi python38Packages.python-csxcad python38Packages.python-openems python38Packages.pythonocc-core python38Packages.vtk python38Packages.vtk_8 python39Packages.dicom2nifti python39Packages.enamlx python39Packages.gdcm python39Packages.python-csxcad python39Packages.python-openems python39Packages.pythonocc-core python39Packages.vtk python39Packages.vtk_8 simpleitk smesh vtk vtkWithQt5 vtk_7

error: --- Error --------------------------------------------------------------------------------------------------------------------------------------- nix
build log of '/nix/store/fw2vh7jyr029c6n12fj2zn20y4zdqxsh-opencascade-oce-0.18.3.drv' is not available
```
