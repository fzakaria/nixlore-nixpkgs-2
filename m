From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapProgram should not move script files. instead, patch shebang lines
Date: Fri, 06 May 2022 20:11:27 +0000
Message-ID: <171689.c1119975391@nixpkgs.nixlore.dev>
In-Reply-To: <171689@nixpkgs.nixlore.dev>
References: <171689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171689#issuecomment-1119975391
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> dupe of #150841 #144981 #142674 and others

yes #150841

> I don't think `makeBinaryWrapper` fixes the issues presented here: python would fail trying to load an ELF file instead of a Bash script.

yes. also mentioned in https://github.com/NixOS/nixpkgs/pull/124556#issuecomment-995559052

> ... or a standard one and load a configuration file where the path is added to the shebang

that would be my ideal solution, as it's more transparent than a million different binary wrappers

here is a demo: https://github.com/milahu/envi

it's a C impl of my `nixenv` bash script, with support for nested wrapping
this will call bash with `.test.py.env0.sh` and `.test.py.env1.sh` files next to the script file `test.py`

im using bash scripts, as that's compatible with the current impl of makeWrapper
and bash scripts give the greatest flexibility &rarr; run arbitrary code in wrappers

> Here you can run into shebang line length limitations if you pass the path.

[127 chars](https://stackoverflow.com/a/10813634/10440128)

```#!/nix/store/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx-nixenv-1.2.345/bin/nixenv xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx```

so we cannot pass the config's absolute path

but usually, there is no need to pass options
as the config path can be derived from the script path: `script.py` &rarr; `.script.py.env0.sh`
also the interpreter arguments are stored in `.script.py.env0.sh`

only non-standard config paths need to be passed as relative paths

```/nix/store/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx-nixenv-1.2.345/bin/nixenv .some-where-else.env0.sh```



> please don't spam a large group of contributors into a new discussion.

sorry for the noise : /
i sent 22 sorries to the nixos foundation, to pay for my sin of pinging 22 people
