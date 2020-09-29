From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim and coc-python: no python interpreter
Date: Tue, 29 Sep 2020 19:42:07 +0000
Message-ID: <98166.c700944133@nixpkgs.nixlore.dev>
In-Reply-To: <98166@nixpkgs.nixlore.dev>
References: <98166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98166#issuecomment-700944133
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upd: found that python executable is exposed to nvim, as it is supposed to, through `g:python3_host_prog` and not `PATH`:

```vim
:echo g:python3_host_prog
/nix/store/gsb3ahrqpd99i4frbrsdb2br3chi88gl-neovim-0.4.4/bin/nvim-python3
```

Apparently the solution would be to allow to populate the `coc-settings.json` with `python.linting.pylintPath`, etc.

I temporarily resorted to the following hack and it kind of works:

```nix
# home.nix
  xdg.configFile."nvim/coc-settings.json".text = ''
    {
      "python.linting.pylintPath": "nix-shell -p 'python3.withPackages(ps: [ps.pylint])' --run 'python -m pylint'"
    }
  '';
```

---

The UX I'd expect is that adding `coc-python` to neovim plugins would automatically include `pylint`, `black`, `isort`, etc in the closure and that neovim would be exposed to their executables. I could work on that some time later, but I wouldn't know how to approach the problem. I find nixpkgs somewhat overwhelming
