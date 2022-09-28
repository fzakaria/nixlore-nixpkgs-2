From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.fcitx-vim: init at 2021-08-15 and handle python3Dependencies for vim
Date: Wed, 28 Sep 2022 12:39:08 +0000
Message-ID: <134219.c1260844661@nixpkgs.nixlore.dev>
In-Reply-To: <134219@nixpkgs.nixlore.dev>
References: <134219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134219#issuecomment-1260844661
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxalica I am modifying a related area of the code in https://github.com/NixOS/nixpkgs/pull/193323 and I wonder how the files created by the following code  is used ?
```
# Assemble all python3 dependencies into a single `site-packages` to avoid doing recursive dependency collection
      # for each plugin.
      # This directory is only for python import search path, and will not slow down the startup time.
      ++ [
        "mkdir -p $out/pack/${packageName}/start/__python3_dependencies"
        "ln -s ${python3Env}/${python3Env.sitePackages} $out/pack/${packageName}/start/__python3_dependencies/python3"
      ]
```
Does vim look as __python3_dependencies/python3 as a builtin feature or do we leverage that later in the vim wrapper ?

EDIT: there is a
```
     wrapProgram "$out/bin/vim" --prefix PATH : "${python3}/bin" \
      --set NIX_PYTHONPATH "${python3}/${python3.sitePackages}"
```
in vim_configurable but it's not using the site-packages in packpath, is it ?
