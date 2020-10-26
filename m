From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma5: Install default KDE apps for music, images and documents
Date: Mon, 26 Oct 2020 03:10:17 +0000
Message-ID: <101725.c716277765@nixpkgs.nixlore.dev>
In-Reply-To: <101725@nixpkgs.nixlore.dev>
References: <101725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101725#issuecomment-716277765
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See my commit message at https://github.com/NixOS/nixpkgs/commit/55bc3e44b793017f02e0f916a017641104297ed3, it has my stance on this. And it's exactly this, we need to ship some default applications, but we need a way for power users to filter apps out that they don't want. 

We use this function in gnome-3 https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/gnome-3/default.nix#L6, and had an option `excludePackages` https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/desktop-managers/gnome3.nix#L428. However, we've tiered the configuration for gnome in an intentional way that a user **cannot** filter out any essential package from the global environment using `excludePackages`.  This has been my personal choice for a intuitive interface to duplicate through the DE modules, and also having an option (if possible) to switch on and off default apps entirely https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/desktop-managers/pantheon.nix#L32. All of this though is dependent on how the environment categorizes applications, like there also could probably be an option to provision kde game applications.
