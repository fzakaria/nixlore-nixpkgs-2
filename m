From: "herrwiese" <herrwiese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/usbguard: don't use path literal for pure evaluation
Date: Wed, 27 Sep 2023 12:08:01 +0000
Message-ID: <257621.c1737265035@nixpkgs.nixlore.dev>
In-Reply-To: <257621@nixpkgs.nixlore.dev>
References: <257621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257621#issuecomment-1737265035
X-GitHub-Login: herrwiese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a `systems` flake which essentially contains my `nixosConfigurations`, which is regularly built by my personal Hydra.  Thus the flake defines `hydraJobs` with one Job per machine, and Hydra fails to evaluate with the path literal.  The affected branch uses `nixpkgs/nixos-unstable-small` for `nixpkgs`.  Besides Hydra, what also fails is `nix flake show` and `nix eval --raw .#nixosConfiguration.<name>.config.system.build.toplevel` for a machine `<name>` which uses the USBGuard module.  Machines/`nixosConfigurations` which don't use it evaluate fine, though.
