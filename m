From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: 1.7.6.post1 -> 2.0.1
Date: Wed, 03 Nov 2021 15:36:29 +0000
Message-ID: <144253.rc742069051@nixpkgs.nixlore.dev>
In-Reply-To: <144253.patch.938a9e00c5b2@nixpkgs.nixlore.dev>
References: <144253@nixpkgs.nixlore.dev> <144253.patch.938a9e00c5b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144253#discussion_r742069051
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/chemistry/cppe/default.nix b/pkgs/development/libraries/science/chemistry/cppe/default.nix
> @@ -0,0 +1,44 @@
> +{ stdenv, lib, fetchFromGitHub, cmake

Instead of making this file generate both the Python bindings and the regular C bindings, maybe you'd consider following the approach that I used in my NUR with the similar (in terms of packaging) ``tweedledum`` library:
* 1 Nix module for the C library: https://github.com/drewrisinger/nur-packages/blob/8c70c747b48bd8b13eb3173aa27d6afdb7f694b1/pkgs/libraries/tweedledum/default.nix
* 1 Nix module for the python library, which inherits the source from the C library: https://github.com/drewrisinger/nur-packages/blob/8c70c747b48bd8b13eb3173aa27d6afdb7f694b1/pkgs/python-modules/tweedledum/default.nix

It's slightly more Nix packaging, but I doubt you'd run into any python version conflicts this way.
