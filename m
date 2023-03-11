From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: set environment variables in zshenv instead of zprofile
Date: Sat, 11 Mar 2023 09:33:22 +0000
Message-ID: <217205.rc1133059911@nixpkgs.nixlore.dev>
In-Reply-To: <217205.patch.8e2e741ab5bd@nixpkgs.nixlore.dev>
References: <217205@nixpkgs.nixlore.dev> <217205.patch.8e2e741ab5bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217205#discussion_r1133059911
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/default.nix b/pkgs/shells/zsh/default.nix
> @@ -64,34 +64,34 @@ stdenv.mkDerivation {
> [...]
> -  if test -r /etc/zprofile; then
> -    . /etc/zprofile
> +  if test -r /etc/zshenv; then
> +    . /etc/zshenv
>    else
>      emulate bash
>      alias shopt=false
>      . /etc/profile

My motivation of this pr is to solve the issue that env vars set in `.zshenv` are overridden by those in `/etc/set-environment` (`$out/etc/zprofile` sources `/etc/profile` which sources `/etc/set-environment`) on NixOS system with `programs.zsh.enable = false`. This issue comes from users of home-manager.

I can think of three proposals to deal with this issue:

Proposal 0: souce `/etc/profile` in `$out/etc/zprofile`, i.e., the old behaviour
  - Pros
    - `config.environment.loginShellInit` is sourced in login zsh
  - Cons
    - env vars set in `.zshenv` are overridden by those in `/etc/set-environment`
	- `config.environment.shellInit` is not sourced in non-login zsh
    - `config.programs.bash.shellInit` is **also** sourced in login zsh
    - `config.programs.bash.loginShellInit` is **also** sourced in login zsh

Proposal 1: souce `/etc/profile` in `$out/etc/zshenv`, i.e., what this patch currently dose
  - Pros
    - env vars set in `.zshenv` are not overridden by those in `/etc/set-environment`
    - `config.environment.shellInit` is sourced in **all** zsh
  - Cons
    - `config.environment.loginShellInit` is **also** sourced in non-login zsh
    - `config.programs.bash.shellInit` is **also** sourced in **all** zsh
    - `config.programs.bash.loginShellInit` is **also** sourced in **all** zsh

Proposal 2: souce `/etc/set-environment` in `$out/etc/zshenv`
  - Pros
    - env vars set in `.zshenv` are not overridden by those in `/etc/set-environment`
    - `config.programs.bash.shellInit` is **not** sourced in **any** zsh
    - `config.programs.bash.loginShellInit` is **not** sourced in **any** zsh
  - Cons
    - `config.environment.shellInit` is **not** sourced in **any** zsh
    - `config.environment.loginShellInit` is **not** sourced in **any** zsh

I prefer proposal 2 because it fixes the issue without any wrong behaviour, i.e., sourcing config of bash. If you want those shell configs in `config.environment`, just set `programs.zsh.enable`.

WDYT?
