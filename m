From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: conda-shell fails to start "no such file"
Date: Sat, 10 Jul 2021 18:14:31 +0000
Message-ID: <114183.c877680595@nixpkgs.nixlore.dev>
In-Reply-To: <114183@nixpkgs.nixlore.dev>
References: <114183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114183#issuecomment-877680595
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep that's what I meant with that comment about requiring a FHS to consume an environment.
But I think you can just use pretty much any FHS really. For example:
```
# Create the environment, which doesn't need FHS e.g.

$ micromamba create -p $PWD/.mamba python=3.7 numpy=1.21.0 -c conda-forge

# Now enter a trivial FHS shell to activate the environment:

$ nix-shell -E 'with import <nixpkgs> {}; (pkgs.buildFHSUserEnv { name = "fhs"; }).env'
$ eval "$(micromamba shell hook -s bash)"
$ micromamba activate $PWD/.mamba
$ python
>>> import numpy as np

```
Or you might want to write a shell.nix to customise the FHS a bit more e.g. set MAMBA_ROOT_PREFIX, PS1, put the micromamba shell hook in there, whatever.

You can of course also use named environments, or install things imperatively within the FHS shell, etc.

In some of the repos I work with I have both anaconda and pypi dependencies and this setup makes it really easy to use what I already have i.e. I install pip through micromamba then activate the environment then run `pip install -r requirements.txt`.
I put this all in a shell.nix then all I have to do is run `nix-shell` to build and enter the environment.
