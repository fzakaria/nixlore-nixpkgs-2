From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] texlive: overrideTeXConfig/withPackages
Date: Sat, 23 Sep 2023 19:53:41 +0000
Message-ID: <250805.rc1335060355@nixpkgs.nixlore.dev>
In-Reply-To: <250805.patch.7620b617e59c@nixpkgs.nixlore.dev>
References: <250805@nixpkgs.nixlore.dev> <250805.patch.7620b617e59c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250805#discussion_r1335060355
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
> @@ -87,14 +130,45 @@ let
> [...]
> +    outputs = [ "out" ] ++ pkgList.nonEnvOutputs;
> +    # This is set primarily to help find-tarballs.nix to do its job
> +    requiredTeXPackages = lib.filter lib.isDerivation pkgList.all;
> +    # useful for inclusion in the `fonts.packages` nixos option or for use in devshells
> +    fonts = "${texmfroot}/texmf-dist/fonts";
> +    overrideTeXConfig = newArgs: self (args // { __calledFromCombine = false; } // newArgs);
> +    withPackages = reqs: self (args // { requiredTeXPackages = ps: requiredTeXPackages ps ++ reqs ps; __calledFromCombine = false; });
> +  };

I have decided that fake multi-output is better here, where all TeX-relevant outputs are captured in `texmfdist` and the likes, and the rest are combined together in separate outputs.

99% of the time, it will result in additional `man` and `info` outputs that can be installed on demand, but will be ignored when using texlive as build input. Why do that: too many things can happen when a user can pass a non-texlive package (e.g. what happens to its man pages?), but with this approach, the result is very predictable.

Apart from that, the main feature here is `.overrideTeXConfig`. This is essentially equivalent to a normal `.override` from `makeOverridable`, but with a different name to distinguish it from `texlive.override` (which changes the inputs).
