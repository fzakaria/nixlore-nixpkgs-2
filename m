From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk_9: init at 9.0.1
Date: Fri, 14 Aug 2020 21:02:36 +0000
Message-ID: <95450.c674270949@nixpkgs.nixlore.dev>
In-Reply-To: <95450@nixpkgs.nixlore.dev>
References: <95450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95450#issuecomment-674270949
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, @jonringer, I created 2 commits:

* vtk_9: init at 9.0.1
* python3Packages.vtk: 7.1.1 -> 9.0.1

VTK continues to be VTK8 and I created VTK_9.

Just Mayavi is failing to build:

```shell
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/thiago/.cache/nixpkgs-review/pr-95450-1/build.nix
builder for '/nix/store/20g91b052l2240ybrgmmpajp5rgf1jz6-python3.7-mayavi-4.7.1.drv' failed with exit code 139; last 10 log lines:
  default: (invalid), range: None
  vtkArrayNorm: Ignoring method: Get/SetWindow
  default: [0, 9223372036854775807), range: None
  vtkChart: Ignoring method: Get/SetSize
  default: [0.0, 0.0, 0.0, 0.0], range: None
  vtkChartXYZ: Ignoring method: Get/SetAxisColor
  default: [0, 0, 0, 255], range: None
  Warning: We cannot determine the trait type of vtkHigherOrderHexahedron.Order
  Warning: We cannot determine the trait type of vtkHigherOrderQuadrilateral.Order
  /nix/store/221cd4xfzwhw46dbjw38q6zrcxw1phdp-setuptools-setup-hook/nix-support/setup-hook: line 17:    23 Segmentation fault      (core dumped) /nix/store/9hdzs3g6rb76grwzlsbxyxwxg2n0fl4a-python3-3.7.8/bin/python3.7 nix_run_setup bdist_wheel
builder for '/nix/store/d3wsd58yf6drwiflqjwpbi6pwqhkqll5-python3.8-mayavi-4.7.1.drv' failed with exit code 139; last 10 log lines:
  default: (invalid), range: None
  vtkArrayNorm: Ignoring method: Get/SetWindow
  default: [0, 9223372036854775807), range: None
  vtkChart: Ignoring method: Get/SetSize
  default: [0.0, 0.0, 0.0, 0.0], range: None
  vtkChartXYZ: Ignoring method: Get/SetAxisColor
  default: [0, 0, 0, 255], range: None
  Warning: We cannot determine the trait type of vtkHigherOrderHexahedron.Order
  Warning: We cannot determine the trait type of vtkHigherOrderQuadrilateral.Order
  /nix/store/0vlj6iv2735hxwssc15q2yrsirxfjcy1-setuptools-setup-hook/nix-support/setup-hook: line 17:    23 Segmentation fault      (core dumped) /nix/store/fjgnz0xfl04hsblsi4ym5y5akfh6mlmy-python3-3.8.5/bin/python3.8 nix_run_setup bdist_wheel
cannot build derivation '/nix/store/ik9crw8hwqdmxw43nilh6qblyzgz2j4h-env.drv': 2 dependencies couldn't be built
[0 built (2 failed), 13 copied (39.8 MiB), 12.6 MiB DL]
error: build of '/nix/store/ik9crw8hwqdmxw43nilh6qblyzgz2j4h-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/95450
2 packages failed to build:
python37Packages.mayavi python38Packages.mayavi

3 packages built:
python37Packages.vtk python38Packages.vtk vtk_9
```
