From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.fcitx-vim: init at 2021-08-15 and handle python3Dependencies for vim
Date: Wed, 28 Sep 2022 13:28:30 +0000
Message-ID: <134219.c1260917259@nixpkgs.nixlore.dev>
In-Reply-To: <134219@nixpkgs.nixlore.dev>
References: <134219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134219#issuecomment-1260917259
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and I wonder how the files created by the following code is used ? Does vim look as __python3_dependencies/python3 as a builtin feature or do we leverage that later in the vim wrapper ?

It creates a dummy package `__python3_dependencies` which provides a `python3` directory with all dependency python modules in it.

When python scripts/plugins are used in Vim, the `python*` directory under `runtimepath` is searched for importing. See `:help python3-directory`. So Vim plugins written in python can correctly import their python dependencies from there.

> ```
>  wrapProgram "$out/bin/vim" --prefix PATH : "${python3}/bin" \
>       --set NIX_PYTHONPATH "${python3}/${python3.sitePackages}"
> ```

This seems unrelated. It tries to make it possible to override vim's python to `python3.withPackages (..)`.
