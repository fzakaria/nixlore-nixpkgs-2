From: "ursi" <ursi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't use `init.vim` with neovim
Date: Wed, 02 Jun 2021 21:10:20 +0000
Message-ID: <125423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125423
X-GitHub-Login: ursi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto With this change, I am no longer able to configure my neovim with my `init.vim`. I tried using `nevom.override { wrapRc = false; }` but it doesn't work because, well, when you look at `all-packages.nix`, `neovim` actually doesn't use the wrapper in this file - or so it seems. But somehow it does use it. If I build neovim changing that default to `false`, then I can use my normal `init.vim` config again. I tried using `wrapNeovimUnstable` manually but it kept breaking so I gave up and just built my system on the commit before the one that introduced this argument. Can you help me figure out what's going on? thanks
https://github.com/NixOS/nixpkgs/blob/6933d068c5d2fcff398e802f7c4e271bbdab6705/pkgs/applications/editors/neovim/wrapper.nix#L29

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125423
