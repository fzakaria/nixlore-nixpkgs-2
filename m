From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Sat, 16 Sep 2023 06:05:55 +0000
Message-ID: <216245.c1722147784@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-1722147784
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does not happen to me, but I also don't use the method I've described in that comment. I might've modified the modules/packages just a bit so it doesn't happen to me. Feel free to check out [my dots](https://github.com/fufexan/dotfiles).

Extremely odd.. your nixpkgs config matches up to exactly to what your dotfiles has (except for the linux-enable-ir-emitter package being a newer version in the nixpkgs module (the dotfiles has v4.5.0 while the nixpkgs module has v4.8.2).

Edit:
I do see the file it's talking about in particular located in the nix store in /libexec/linux-enable-ir-emitter/ folder, maybe the package should symlink directly to the `/usr/libexec` folder? This folder doesn't seem to exist by default on NixOS. Or possibly the command that's trying to access this file should be modified to point to the nix store location where the file actually is located in
