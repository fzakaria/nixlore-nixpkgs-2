From: "gergelyfabian" <gergelyfabian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel: PATH differs between ctx.actions.run and ctx.actions.run_shell
Date: Wed, 17 Nov 2021 13:33:19 +0000
Message-ID: <94222.c971587370@nixpkgs.nixlore.dev>
In-Reply-To: <94222@nixpkgs.nixlore.dev>
References: <94222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94222#issuecomment-971587370
X-GitHub-Login: gergelyfabian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > There is a parameter for `run()`, called `use_default_shell_env` that you can set to `True`:
> 
> We have found in the past that `use_default_shell_env = True` causes frequent cache invalidation as it invalidates build actions whenever an env-var like `PATH` changes. See e.g. [tweag/rules_haskell#1096](https://github.com/tweag/rules_haskell/issues/1096). In that specific case we worked around the issue by providing standard shell tools through a Bazel toolchain that is imported from Nix in a controlled way using `rules_sh`. See [tweag/rules_haskell#1136](https://github.com/tweag/rules_haskell/pull/1136) and [tweag/rules_haskell#1143](https://github.com/tweag/rules_haskell/pull/1143). `rules_sh` has since been factored out into a standalone rule set https://github.com/tweag/rules_sh with Nix integration implemented in [`rules_nixpkgs`](https://github.com/tweag/rules_nixpkgs/#nixpkgs_sh_posix_configure).

Another way to fix the changing `PATH` issue affecting cache usage is to use `--incompatible_strict_action_env`, and this is the way that I have seen work well.
