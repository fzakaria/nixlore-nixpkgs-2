From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOs: environment variables can't be reordered
Date: Fri, 13 Oct 2023 20:51:10 +0000
Message-ID: <258127.c1762204688@nixpkgs.nixlore.dev>
In-Reply-To: <258127@nixpkgs.nixlore.dev>
References: <258127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258127#issuecomment-1762204688
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oooh. I like the DAG solution. Seems a bit overengineered, but it's definitely more elegant compared to sorting by integer indices.

As for "solving" my problems, the main issue I have with the current behaviour is that it is surprising and/or inconsistent. So while both issues could definitely be worked around, this assumes that the user already knows about this weird behaviour and figuring it out was quite annoying.

You can tell that this is a surprising behaviour, because even some official NixOS modules seem to expect it to work. Here's a random sample of offenders that I've found:
- [`users-groups`](https://github.com/NixOS/nixpkgs/blob/6c5f6bc0044ff0b1db48ecbf31d9c170f1e998aa/nixos/modules/config/users-groups.nix#L733) (this one is especially notable as it is propagated to all `environment.profileRelativeEnvVars` and `environment.profileRelativeSessionVariables`)
- [`tmux`](https://github.com/NixOS/nixpkgs/blob/6c5f6bc0044ff0b1db48ecbf31d9c170f1e998aa/nixos/modules/programs/tmux.nix#L216)
- [`installation-cd-graphical-calamares-gnome`](https://github.com/NixOS/nixpkgs/blob/6c5f6bc0044ff0b1db48ecbf31d9c170f1e998aa/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-gnome.nix#L35)

---

On the other hand, if we aren't going to allow the user to specify the export order, I would actually prefer if referencing other environment variables (excluding already preset vars like `$HOME` and `$USER`) didn't work at all. So instead of
```sh
export A="${B}"
export B="foo"
export C="${B}"
```
we should do something like
```sh
export \
    A="${B}" \
    B="foo" \
    C="${B}"
```
which doesn't sequence the assignments.

P.S. `LC_*` variables would have to be set **after** `LOCALE_ARCHIVE`, not before, but I guess, `environment.*.LOCALE_ARCHIVE` could have special logic that pulls it up to the top of the script.
