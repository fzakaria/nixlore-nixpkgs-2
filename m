From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.neovim.enable makes neovim unable to read configurations.
Date: Sun, 05 Sep 2021 22:55:21 +0000
Message-ID: <134617.c913241219@nixpkgs.nixlore.dev>
In-Reply-To: <134617@nixpkgs.nixlore.dev>
References: <134617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134617#issuecomment-913241219
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Look at your `nvim` executable, it wraps the call to neovim passing it a config from the nix store, like `nvim -u /nix/store/xxx-init.vim`. Neovim called with `-u` wont read the file in ~/.config/nvim . You should source that file yourself. Note that home-manager generates ~/.config/nvim/init.vim . 
Basically once you start to manage the config via nix, nix tries to be pure and not load something it has no control over. In practice it's possible to bypass by sourcing ~/.config/nvim/init.vim yourself. Check the tracker, there are several issues/pull requests about this.
