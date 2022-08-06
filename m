From: "cigrainger" <cigrainger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zenbones.nvim
Date: Sat, 06 Aug 2022 07:11:16 +0000
Message-ID: <185380.c1207164347@nixpkgs.nixlore.dev>
In-Reply-To: <185380@nixpkgs.nixlore.dev>
References: <185380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185380#issuecomment-1207164347
X-GitHub-Login: cigrainger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a go with the following:

```nix
  zenbones = pkgs.vimUtils.buildVimPlugin {
    name = "zenbones";
    src = pkgs.fetchFromGitHub {
      owner = "mcchrish";
      repo = "zenbones.nvim";
      rev = "e2ac0557a3df217e5d82b7e580af75c244602a33";
      sha256 = "sha256-63JrB2mklWxZyniMsRMiEn1H00HoV4gmXhoB/BAw2kQ=";
    };
  };
```

but got the following error:

```sh
error: builder for '/nix/store/hf822qynkpgcq00w0qxfv2wxaww570kn-vimplugin-zenbones.drv' failed with exit code 2;
       last 10 log lines:
       > configuring
       > no configure script, doing nothing
       > building
       > build flags: SHELL=/nix/store/kdakh3hx6mxh45jqpcynz1lp2y3f82yp-bash-5.1-p16/bin/bash
       > nvim --headless -u NORC \
       >         --cmd 'set rtp+=.' \
       >   --cmd 'lua require("zenbones.shipwright").run()' \
       >     --cmd 'q'
       > /nix/store/kdakh3hx6mxh45jqpcynz1lp2y3f82yp-bash-5.1-p16/bin/bash: line 1: nvim: command not found
       > make: *** [makefile:2: make] Error 127
       For full logs, run 'nix log /nix/store/hf822qynkpgcq00w0qxfv2wxaww570kn-vimplugin-zenbones.drv'.
```
