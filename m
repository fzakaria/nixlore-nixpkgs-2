From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudnnPackages: Remove statically linked .a files.
Date: Thu, 11 Mar 2021 02:55:33 +0000
Message-ID: <115768.c796397428@nixpkgs.nixlore.dev>
In-Reply-To: <115768@nixpkgs.nixlore.dev>
References: <115768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115768#issuecomment-796397428
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is something somewhat unfortunate with the interaction of `cudnnPackages` and `callPackages`.  You can't directly use `.override` on packages like `cudnn_cudatoolkit_11_2`.

`cudnnPackages` is defined with `callPackages` here:

https://github.com/NixOS/nixpkgs/blob/eb0952e45e78443248be9b26301acfd269274493/pkgs/top-level/all-packages.nix#L3514-L3527

`pkgs/development/libraries/science/math/cudnn/default.nix` has the following arguments (basically just the various cudatoolkit versions):

https://github.com/NixOS/nixpkgs/blob/eb0952e45e78443248be9b26301acfd269274493/pkgs/development/libraries/science/math/cudnn/default.nix#L1

Each of the `cudnn_cudatoolkit_*` packages is defined with `callPackage` in the above file:

https://github.com/NixOS/nixpkgs/blob/eb0952e45e78443248be9b26301acfd269274493/pkgs/development/libraries/science/math/cudnn/default.nix#L3-L21

The cudnn generic.nix args look like the following:

https://github.com/NixOS/nixpkgs/blob/eb0952e45e78443248be9b26301acfd269274493/pkgs/development/libraries/science/math/cudnn/generic.nix#L1-L23

--------------------------------------------------------------

The problem here is that the `.override` on the packages produced with `callPackages` gives you the ability to override arguments passed to `callPackages`.  In the case of cudnn, it gives you the ability to override these:

https://github.com/NixOS/nixpkgs/blob/eb0952e45e78443248be9b26301acfd269274493/pkgs/development/libraries/science/math/cudnn/default.nix#L1

I could do something like this:

```console
$ nix-build -E 'with import ./. {}; cudnn_cudatoolkit_11_2.override { cudatoolkit_11_2 = cudatoolkit_11_2; }'
/nix/store/chncvxzv80p006i1ajz4mpq9xjkv9pmm-cudatoolkit-11.2-cudnn-8.1.0
```

However, `.override` does _not_ give you the ability to override the arguments to the `generic.nix` `callPackage` defined here:

https://github.com/NixOS/nixpkgs/blob/eb0952e45e78443248be9b26301acfd269274493/pkgs/development/libraries/science/math/cudnn/generic.nix#L1-L23

So this doesn't work:

```console
$ nix-build -E 'with import ./. {}; cudnn_cudatoolkit_11_2.override { fetchurl = fetchurl; }'
error: anonymous function at pkgs/development/libraries/science/math/cudnn/default.nix:1:1 called with unexpected argument 'fetchurl', at lib/customisation.nix:170:63
```

This is quite surprising.

You can see how I worked around this in https://github.com/NixOS/nixpkgs/pull/115768#issuecomment-796388639 by using `overrideDerivation` to get a references to the underlying `cudnn_cudatoolkit_11_2` derivation, so I could call the actual `.override` function.

------------------------------------------

My suggestion here would be to either restructure

 https://github.com/NixOS/nixpkgs/blob/eb0952e45e78443248be9b26301acfd269274493/pkgs/development/libraries/science/math/cudnn/default.nix#L1

so it gets all the arguments defined in 

https://github.com/NixOS/nixpkgs/blob/eb0952e45e78443248be9b26301acfd269274493/pkgs/development/libraries/science/math/cudnn/generic.nix#L6-L11

so that the arguments are easily overridable.

Or, just stop using `callPackages` for `cudnnPackages`.

Although, I don't think problem should affect whether or not this PR gets merged in, since it is sort of orthogonal.
