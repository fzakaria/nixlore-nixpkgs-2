From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packages-config: drop versioned emacsPackages alias
Date: Sat, 15 Oct 2022 22:10:06 +0000
Message-ID: <151829.c1279841152@nixpkgs.nixlore.dev>
In-Reply-To: <151829@nixpkgs.nixlore.dev>
References: <151829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151829#issuecomment-1279841152
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It used to not exist outside of `aliases.nix` (in favor of `emacs.pkgs`), since there was no need for it, since it was fine that Hydra ignored it. Thus there was the need to create the alias in `packages-config.nix`, since we evaluate nixpkgs with `allowAliases = false` and `nix-env` would also have no way to figure out `emacs.pkgs` is a thing.

Since the main Hydra is building `emacs.pkgs` now, we needed the alias in `all-packages.nix` again. Having a dedicated emacs jobset in the future may eliminate this need, though.
