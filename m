From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] pythonPackages.*: Disable various checkPhases with zero tests run, libgda: Fix building with newest mysql, vtk_{7,8}: Fix compiling
Date: Fri, 08 Jan 2021 21:52:34 +0000
Message-ID: <108799.rc554212063@nixpkgs.nixlore.dev>
In-Reply-To: <108799.rc554137392@nixpkgs.nixlore.dev>
References: <108799@nixpkgs.nixlore.dev> <108799.rc554137392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108799#discussion_r554212063
X-GitHub-Login: SuperSandro2000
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

For me this is the new hash because something probably changed or the patch got rebased.
