From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim module: Filetype seems detected by filetype.lua but is not applied
Date: Mon, 08 May 2023 21:59:33 +0000
Message-ID: <230649.c1539108037@nixpkgs.nixlore.dev>
In-Reply-To: <230649@nixpkgs.nixlore.dev>
References: <230649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230649#issuecomment-1539108037
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a difference between the `neovim-unwrapped` derivation and the `nvim` executable built through the `nix develop` environment?

I think there are differences in the cmake flags.

> @doronbehar Just to be sure I have understood correctly what you meant by "I can confirm, with `neovim-unwrapped` tested", did you also reproduce the issue?

Aish, actually, with `neovim-unwrapped`, I did not reproduce the issue - I had a typo when I tested the issue initially.

In my case, I have in my `$PATH` a `nvim-unwrapped` executable pointing to the `${neovim-unwrapped}/bin/nvim` executable, and that's the executable I used to test your issue.

Actually, even with _my_ wrapped `nvim` I still can't reproduce the issue. However I do some non trivial setups to via the `customRc` argument, here's a link to my full `neovim` package definition:

https://gitlab.com/doronbehar/nixos-configs/-/blob/41a21c0b2322660ca45c049b5c6a2e1a96a74f1d/overlays/shell-programs.nix#L20-88

If you use NixOS you can also use:

https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=neovim

Or just read the source from Nixpkgs to see what arguments are accepted:

https://github.com/NixOS/nixpkgs/blob/5d2c0216f513b7cd33d1733a21662594df88ea21/pkgs/applications/editors/neovim/wrapper.nix#L13-L35

I think that indeed this is a Nix specific issue but I'm not sure what it is exactly.
