From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] pythonPackages.*: Disable various checkPhases with zero tests run, libgda: Fix building with newest mysql, vtk_{7,8}: Fix compiling
Date: Fri, 08 Jan 2021 19:08:21 +0000
Message-ID: <108799.rc554137392@nixpkgs.nixlore.dev>
In-Reply-To: <108799.patch.19983c6cb5be@nixpkgs.nixlore.dev>
References: <108799@nixpkgs.nixlore.dev> <108799.patch.19983c6cb5be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108799#discussion_r554137392
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clifford/default.nix b/pkgs/development/python-modules/clifford/default.nix
> @@ -22,12 +22,15 @@ buildPythonPackage rec {
> [...]
> -  }) ];
> +
> +  patches = [
> +    (fetchpatch {
> +      # Compatibility with h5py 3.
> +      # Will be included in the next releasse after 1.3.1
> +      url = "https://github.com/pygae/clifford/pull/388/commits/955d141662c68d3d61aa50a162b39e656684c208.patch";
> +      sha256 = "0pkpwnk0kfdxsbzsxqlqh8kgif17l5has0mg31g3kyp8lncj89b1";

Pretty sure this hash is wrong.

```
$ nix-prefetch-url 'https://github.com/pygae/clifford/commit/955d141662c68d3d61aa50a162b39e656684c208.patch'
path is '/nix/store/ya0hpzdm4kd6gaxx0abv7hn1xcadinq0-955d141662c68d3d61aa50a162b39e656684c208.patch'
00m8ias58xycn5n78sy9wywf4wck1v0gb8gzmg40inzdiha93jyz
```

The new hash you've pasted is the hash of the `.diff`, not the hash of the `.patch`.
