From: "iosmanthus" <iosmanthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tilix fails to build due to dmd
Date: Fri, 19 Mar 2021 08:19:51 +0000
Message-ID: <103829.c802642911@nixpkgs.nixlore.dev>
In-Reply-To: <103829@nixpkgs.nixlore.dev>
References: <103829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103829#issuecomment-802642911
X-GitHub-Login: iosmanthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @cawilliamson I'd been using the following (although this issue did prompt me to try out Alacritty so by now I've switched to that):
> 
> ```nix
> {
>   nixpkgs.overlays = [
>     (self: super: {
>       # https://github.com/NixOS/nixpkgs/issues/103829
>       tilix = (import (builtins.fetchTarball {
>         url =
>           "https://github.com/NixOS/nixpkgs/archive/dc0f5ed6d20bef391a0bbc9986c24f1388a20c6b.tar.gz";
>         sha256 = "0lfh5d8nl9266iwymp14xg1xpkn1cyr13c2r82bs3h49551qid8p";
>       }) { config = { allowUnfree = true; }; }).tilix;
>     })
>   ];
> }
> ```

This version of `tilix` has some "bugs" which complain about the library was too old. This causes my input method to fail to work in `tilix` but works in the `archlinux` becuase its gtk version is too old.
