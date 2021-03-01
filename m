From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compilation support for systemd broken
Date: Mon, 01 Mar 2021 21:45:28 +0000
Message-ID: <114687.c788319648@nixpkgs.nixlore.dev>
In-Reply-To: <114687@nixpkgs.nixlore.dev>
References: <114687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114687#issuecomment-788319648
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

elogind requires some patching to get to work, and seems to fail on the same issue, so don't think that is of much use.

I've looked into this some more, and this (the wrapped python) seems to be the culprit:

```
#! /nix/store/lgz912kkvxlxci75y0il50a768nxi8nw-bash-4.4-p23-aarch64-unknown-linux-gnu/bin/bash -e
export NIX_PYTHONPREFIX='/nix/store/l7apqildsw74vncghsi027ingm8xy9xz-python3-3.8.8-env'
export NIX_PYTHONEXECUTABLE='/nix/store/l7apqildsw74vncghsi027ingm8xy9xz-python3-3.8.8-env/bin/python3.8'
export NIX_PYTHONPATH='/nix/store/l7apqildsw74vncghsi027ingm8xy9xz-python3-3.8.8-env/lib/python3.8/site-packages'
export PYTHONNOUSERSITE='true'
exec "/nix/store/yl69v76azrz4daiqksrhb8nnmdiqdjg9-python3-3.8.8/bin/python3"  "$@"
```

```
#! /nix/store/f7jzmxq9bpbxsg69cszx56mw14n115n5-bash-4.4-p23/bin/bash -e
export NIX_PYTHONPREFIX='/nix/store/7c2ww79kzjip95n763wd0995v8lwdcaz-python3-3.8.8-env'
export NIX_PYTHONEXECUTABLE='/nix/store/7c2ww79kzjip95n763wd0995v8lwdcaz-python3-3.8.8-env/bin/python3.8'
export NIX_PYTHONPATH='/nix/store/7c2ww79kzjip95n763wd0995v8lwdcaz-python3-3.8.8-env/lib/python3.8/site-packages'
export PYTHONNOUSERSITE='true'
exec "/nix/store/yl69v76azrz4daiqksrhb8nnmdiqdjg9-python3-3.8.8/bin/python3"  "$@"
```

Somehow the target shell is injected in the wrapped python, even though python3.withPackages is listed in nativeBuildInputs.

Also running into an unrelated issue, but it is annoying that `nix develop` doesn't work for this package.

It doesn't seem like giving patchShebangs a hint with `--build` helps in this case.

Or am I misunderstanding something here?
