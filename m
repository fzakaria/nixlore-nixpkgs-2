From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: init 1.3.0
Date: Tue, 03 Oct 2023 19:41:05 +0000
Message-ID: <257063.c1745611597@nixpkgs.nixlore.dev>
In-Reply-To: <257063@nixpkgs.nixlore.dev>
References: <257063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257063#issuecomment-1745611597
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LVIM 1.3.0 is incompatible with nerdfonts 3. https://github.com/LunarVim/LunarVim/pull/4111
Since nixpkgs has nerdfonts 3, my nixos machine doesnt render properly.
It might be a good idea to add that patch until lvim cuts a new release.

Switching this derivation from tag `1.3.0` to branch `release-1.3/neovim-0.9` resolves the issue on my nixos machine, so I think the next lvim release should bring the fix.

Btw, now that I have filled your inbox, just want to say thank you for working on this :)

edit:
```
patches = [(
  pkgs.fetchurl {
    url = "https://github.com/LunarVim/LunarVim/commit/d187cbd03fbc8bd1b59250869e0e325518bf8798.patch";
    sha256 = "00677d3d5a4882d7ee5709e0494a5d8f7c58cea8bdcf467ce59222f9cc493366";
  }
)];
```
