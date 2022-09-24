From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zenbones.nvim
Date: Sat, 24 Sep 2022 15:32:03 +0000
Message-ID: <185380.c1256995125@nixpkgs.nixlore.dev>
In-Reply-To: <185380@nixpkgs.nixlore.dev>
References: <185380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185380#issuecomment-1256995125
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had a go with the following:
> 
> ```nix
>   zenbones = pkgs.vimUtils.buildVimPlugin {
>     name = "zenbones";
>     src = pkgs.fetchFromGitHub {
>       owner = "mcchrish";
>       repo = "zenbones.nvim";
>       rev = "e2ac0557a3df217e5d82b7e580af75c244602a33";
>       sha256 = "sha256-63JrB2mklWxZyniMsRMiEn1H00HoV4gmXhoB/BAw2kQ=";
>     };
>   };
> ```

@cigrainger This is normally enough for most vim plugins. What is problem in this case is that the root directory of "zenbones.nvim" repository contains a `makefile`. `stdenv.mkDerivation`, which is used under the hood by `vimUtils.buildVimPlugin`, has the default behaviour of calling `make` during `buildPhase` if there is a Makefile. The `makefile` contains:
``` make

make:
	nvim --headless -u NORC \
		--cmd 'set rtp+=.' \
		--cmd 'lua require("zenbones.shipwright").run()' \
		--cmd 'q'
```
So it tries to run `nvim` which is not available inside the build environment as you noticed. But I don't think this Makefile is for end users, so rather than adding `neovim` to the build environment you can also skip calling `make`:

``` nix
zenbones = pkgs.vimUtils.buildVimPlugin {
  name = "zenbones";
  src = pkgs.fetchFromGitHub {
    owner = "mcchrish";
    repo = "zenbones.nvim";
    rev = "e2ac0557a3df217e5d82b7e580af75c244602a33";
    sha256 = "sha256-63JrB2mklWxZyniMsRMiEn1H00HoV4gmXhoB/BAw2kQ=";
  };
  dontBuild = true;
}
```

I tested the derivation above and it seems to be working as expected after:
``` vim
let g:zenbones_compat = 1
colorscheme zenbones
```
