From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim 0.5.0 fails to build
Date: Tue, 14 Sep 2021 14:37:49 +0000
Message-ID: <137829.c919214532@nixpkgs.nixlore.dev>
In-Reply-To: <137829@nixpkgs.nixlore.dev>
References: <137829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137829#issuecomment-919214532
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> substituteStream(): WARNING: pattern 'Name=Neovim' doesn't match anything in file '/nix/store/0a1ybbq252b46dzi5g644rfmmkbbblz8-neovim-0.5.0/share/applications/nvim.desktop'

Is very concerning, I don't see how it can fail https://github.com/NixOS/nixpkgs/blob/c50a3bfc4d2d59f2ed5fe55f6c682893599e78f0/pkgs/applications/editors/neovim/wrapper.nix#L58-L59

I cannot reproduce this on 253aecf69ed corresponding to your root channel:
```sh
$ git checkout 253aecf69ed && nix run -f . neovim -c nvim -u NONE -c :checkhealth
```

Also not on latest `nixos-unstable`:
```sh
$ git checkout upstream/nixpkgs-unstable && git rev-parse HEAD && nix run -f . neovim -c nvim -u NONE -c :checkhealth
HEAD is now at 071317d5432 Merge pull request #137754 from r-ryantm/auto-update/duckdb
071317d543205ee5f5611d391a37582f9b282240 
```

My initial feeling was to blame https://github.com/NixOS/nixpkgs/pull/136429, but it does not look like it changed anything that could cause the error and I cannot reproduce the error even with the PR in the tree

So it looks like something is wrong in your environment? Perhaps you have an overlay active?

Did it work before? Is it feasible for you to bisect and figure out which commit broke it?
