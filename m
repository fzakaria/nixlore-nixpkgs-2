From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: wrapper improvements
Date: Tue, 02 Nov 2021 10:11:23 +0000
Message-ID: <144134.c957297113@nixpkgs.nixlore.dev>
In-Reply-To: <144134@nixpkgs.nixlore.dev>
References: <144134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144134#issuecomment-957297113
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `--clean` is typically something you would enable at runtime so it's weird to enable it at buildtime, better not wrapping neovim then ?
 
`--clean` **must** go before `-u GENERATEDRC`

![image](https://user-images.githubusercontent.com/9866621/139826064-d70e27e0-06f9-4ee5-aece-d80a55a8a1ba.png)

(Just 7h later)

![image](https://user-images.githubusercontent.com/9866621/139826503-4fd786fa-6cdf-45b8-bfe6-5f72a41dadfa.png)


> Your usecase may be better served by home-manager where the wrapping is minimal, so `nvim --clean` works out of the box.

I want a wrapped build of neovim that can be used outside of home-manager I don't want to use home-manager to build it... I plan to put it in containers, nix-bundle it, etc. 

home-manager looks like it also uses `wrapNeovimUnstable` and only has an option to add wrapper args after `-u GENERATEDRC`. I do not see any `--clean` or `XDG_CONFIG_HOME=/dev/null` that would stop the home-manager neovim from also reading `~/.config/nvim/init.vim`. Infact since home-manager doesn't wrapRc it dumps to `~/.config/nvim/init.vim` and is not portable, it can't be used with multiple separate configs, etc
