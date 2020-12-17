From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvimpager: init at 0.9
Date: Thu, 17 Dec 2020 22:14:51 +0000
Message-ID: <107057.rc545438388@nixpkgs.nixlore.dev>
In-Reply-To: <107057.patch.976a7904454c@nixpkgs.nixlore.dev>
References: <107057@nixpkgs.nixlore.dev> <107057.patch.976a7904454c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107057#discussion_r545438388
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nvimpager/default.nix b/pkgs/tools/misc/nvimpager/default.nix
> @@ -0,0 +1,46 @@
> +{ fetchFromGitHub
> +, pkgs

I'm sorry that I initially missed it, but can you please list the dependencies (`ncurses`, `neovim`, ...) here rather than `pkgs`? With such a change, it's possible to replace a dependency for this package like this:

```
nvimpager.override {
  ncurses = mycustomncurses;
}
```
