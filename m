From: "maratbn" <maratbn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Getting `error: The option 'programs.neovim' defined in '/etc/nixos/configuration.nix' does not exist.`
Date: Fri, 11 Jun 2021 00:24:59 +0000
Message-ID: <126443.c859173455@nixpkgs.nixlore.dev>
In-Reply-To: <126443@nixpkgs.nixlore.dev>
References: <126443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126443#issuecomment-859173455
X-GitHub-Login: maratbn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out I was in the wrong channel.  I was in `20.09` but needed to switch to `21.05`.  I did so and now the neovim configuration works.

Output of `nix-shell -p nix-info --run "nix-info -m"` now:

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.114, NixOS, 21.05.876.60cce7e5e1f (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.05.876.60cce7e5e1f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

The commit 60cce7e5e1f is a descendant of 1e510a65a3596bc052167fe05a662cbcbc488989 which adds the module.
