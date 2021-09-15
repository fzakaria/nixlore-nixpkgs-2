From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Vim remove share/runtime/NAME prefix from the installed folder
Date: Wed, 15 Sep 2021 04:35:32 +0000
Message-ID: <136429.c919692511@nixpkgs.nixlore.dev>
In-Reply-To: <136429@nixpkgs.nixlore.dev>
References: <136429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136429#issuecomment-919692511
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Nix expressions I use for (Neo)Vim aren't particularly interesting. I only use it to install Neovim and a handful of plugins with Home Manager's `home.packages` option.

* https://github.com/midchildan/dotfiles/blob/87608732484d47c755b475576e5c79abdaa89012/home/.config/nixpkgs/home.d/dotfiles/profiles/development.nix#L16-L25
* https://github.com/midchildan/dotfiles/blob/87608732484d47c755b475576e5c79abdaa89012/home/.config/nixpkgs/home.d/dotfiles/profiles/minimal.nix#L20-L21
* https://github.com/midchildan/dotfiles/blob/87608732484d47c755b475576e5c79abdaa89012/home/.config/nixpkgs/home.d/dotfiles/pkgs/neovim.nix

I'm mostly concerned about this PR effectively disabling the ability to install vim plugins in the same way as other Nix packages, which I believe to be a quite disruptive change. I'm aware that users can work around the new behavior, and if this change becomes permanent, I'd create wrapper packages for each vim plugins I use to simulate previous behavior. However, if the cost of retaining the previous behavior in Nixpkgs is three additional subdirectories in the resulting packages, I'd prefer the previous behavior be restored.
