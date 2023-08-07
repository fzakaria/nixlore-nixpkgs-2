From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nixosSystem: Remove deprecated arguments, deprecate pkgs argument, and add errors to specialArgs
Date: Mon, 07 Aug 2023 10:08:16 +0000
Message-ID: <247448.rc1285662206@nixpkgs.nixlore.dev>
In-Reply-To: <247448.rc1285471459@nixpkgs.nixlore.dev>
References: <247448@nixpkgs.nixlore.dev> <247448.rc1285471459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247448#discussion_r1285662206
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/eval-config.nix b/nixos/lib/eval-config.nix
> @@ -57,14 +53,12 @@ let
>          # they way through, but has the last priority behind everything else.
>          nixpkgs.system = lib.mkDefault system;
>        })
> -      ++
> -      (optional (pkgs_ != null) {
> -        _module.args.pkgs = lib.mkForce pkgs_;
> -      })

Yeah that should either be changed to a error or added back

I think specialArgs should at least have a warning saying it can potentially be harmful
