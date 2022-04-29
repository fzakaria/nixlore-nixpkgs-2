From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python applications propagate python and messes up PATH
Date: Fri, 29 Apr 2022 18:39:02 +0000
Message-ID: <170887.c1113609106@nixpkgs.nixlore.dev>
In-Reply-To: <170887@nixpkgs.nixlore.dev>
References: <170887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170887#issuecomment-1113609106
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> yq is written as `buildPythonPackage` but in all-packages.nix, it is defined as `yq = python3.pkgs.toPythonApplication python3.pkgs.yq;`. I believe toPythonApplication should strip python from the propagated inputs: I dont want to develop with it, I want the application. Otherwise I would have selected the python module `yq`



https://github.com/NixOS/nixpkgs/blob/27078775c0b3f77bdf4cf9fd787842cf5c823dce/pkgs/top-level/python-packages.nix#L82-L91

propagatedBuildInputs is not stripped
adding `      propagatedBuildInputs = [];`

fails with
```
python3.9-yq> ERROR: Could not find a version that satisfies the requirement toml>=0.10.0 (from yq) (from versions: none)
python3.9-yq> ERROR: No matching distribution found for toml>=0.10.0
```
