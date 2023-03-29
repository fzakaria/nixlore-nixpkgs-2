From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: set environment variables in zshenv instead of zprofile
Date: Wed, 29 Mar 2023 03:52:13 +0000
Message-ID: <217205.c1487907106@nixpkgs.nixlore.dev>
In-Reply-To: <217205@nixpkgs.nixlore.dev>
References: <217205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217205#issuecomment-1487907106
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW this totally broke zsh for me, every new shell was sourcing `/etc/set-environment` unconditionally, so resetting `PATH` (and removing anything inserted by adding nix-shell etc...).

Adding `programs.zsh.enable = true` in my system config didn't fix things.  

(I haven't investigated this deeply at all, but the `if [ -z "" ];` looks very suspect to me...)

```bash
❯ cat /nix/store/z2cnzz34sqrk8zwqq2g7sq0pfj8kk6j8-zsh-5.9/etc/zshenv_zwc_is_used
if test -e /etc/NIXOS; then
  if test -r /etc/zshenv; then
    . /etc/zshenv
  else
    emulate bash
    alias shopt=false
    if [ -z "" ]; then
      . /etc/set-environment
    fi
    unalias shopt
    emulate zsh
  fi
  if test -r /etc/zshenv.local; then
    . /etc/zshenv.local
  fi
else
  # on non-nixos we just source the global /etc/zshenv as if we did
  # not use the configure flag
  if test -r /etc/zshenv; then
    . /etc/zshenv
  fi
fi
```
