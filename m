From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm-review: Init at 2.3.3
Date: Thu, 03 Dec 2020 09:32:46 +0000
Message-ID: <105371.rc535006050@nixpkgs.nixlore.dev>
In-Reply-To: <105371.rc532285900@nixpkgs.nixlore.dev>
References: <105371@nixpkgs.nixlore.dev> <105371.rc532285900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105371#discussion_r535006050
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/node-composition.nix b/pkgs/development/compilers/elm/packages/node-composition.nix
> @@ -5,8 +5,8 @@
>    }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs-12_x"}:
>  
>  let
> -  nodeEnv = import ../../../node-packages/node-env.nix {
> -    inherit (pkgs) stdenv python2 util-linux runCommand writeTextFile;
> +  nodeEnv = import ./node-env.nix {
> +    inherit (pkgs) stdenv python2 utillinux runCommand writeTextFile;

so in this PR I did not change any of generated file, just regenerated them. This suggestion is to change a file which was generated. This change in how node2nix generates file is also why we now need our own node-env.nix. I'm not sure if anything needs fixing because the newly generated files do work just fine. I think all we would need to avoid creating node-env.nix would be to regenerate nodePackages as well which I don't want to do to keep scope of this change small.

Furthermore I think it'll be better for node2nix maintainers if we would break the dependecy on their node-env.nix for a moment so they can do the transition to new format on their own terms without breaking elmPackages.
