From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: let overrideAttrs accept attrset OR function
Date: Thu, 22 Jun 2023 11:59:36 +0000
Message-ID: <239005.c1602512419@nixpkgs.nixlore.dev>
In-Reply-To: <239005@nixpkgs.nixlore.dev>
References: <239005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239005#issuecomment-1602512419
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The difference is going to be small, so you don't want to check performance on ofborg's merge commits which may have a different `master` parent. You can get more reliable stats with something like
`NIX_SHOW_STATS=1 nix-instantiate --expr '(import ./nixos { configuration = { boot.loader.grub.enable = false; fileSystems."/".device = "x"; services.xserver.enable = true; services.xserver.desktopManager.gnome.enable = true; }; }).config.system.build.toplevel'`
