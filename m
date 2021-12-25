From: "udf" <udf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nicotine-plus: No GSettings schemas are installed on the system
Date: Sat, 25 Dec 2021 19:52:18 +0000
Message-ID: <142014.c1001066601@nixpkgs.nixlore.dev>
In-Reply-To: <142014@nixpkgs.nixlore.dev>
References: <142014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142014#issuecomment-1001066601
X-GitHub-Login: udf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the glib setup hook isn't setting `$GSETTINGS_SCHEMAS_PATH` for some reason (maybe it's not running?)

The wrapped file looks something like (`cat $(which nicotine-plus)`)
```bash
#! /nix/store/a54wrar1jym1d8yvlijq0l2gghmy8szz-bash-5.1-p12/bin/bash -e
export XDG_DATA_DIRS='/nix/store/gkx1aqa5ld1lxrkv9c5j7f8k7npzv9vp-nicotine-plus-3.1.1/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export GI_TYPELIB_PATH=<removed for brevity>
exec -a "$0" "/nix/store/gkx1aqa5ld1lxrkv9c5j7f8k7npzv9vp-nicotine-plus-3.1.1/bin/.nicotine-plus-wrapped"  "$@"
```
So the packages `/share` is being added to `$XDG_DATA_DIRS`, which happens here:
https://github.com/NixOS/nixpkgs/blob/384d9fe3666cfb2bf87a3de54a17e443edceaf80/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh#L21-L28

Right above it, `$GSETTINGS_SCHEMAS_PATH` gets added to `$XDG_DATA_DIRS` if it's present, but that doesn't show in the wrapper, so the variable is not getting set.
