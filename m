From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/rust-motd: allow ordering sections
Date: Wed, 27 Sep 2023 10:30:48 +0000
Message-ID: <256407.rc1338403744@nixpkgs.nixlore.dev>
In-Reply-To: <256407.rc1337882674@nixpkgs.nixlore.dev>
References: <256407@nixpkgs.nixlore.dev> <256407.rc1337882674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256407#discussion_r1338403744
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/rust-motd.nix b/nixos/modules/programs/rust-motd.nix
> @@ -45,14 +106,22 @@ in {
>            `programs.rust-motd` is incompatible with `users.motd`!
>          '';
>        }
> +      { assertion = length cfg.order == length (attrNames cfg.settings)
> +          && all (section: cfg.settings?${section}) cfg.order;

When you think you know your Nix, a wild @infinisil appears :sweat_smile: 
Jokes aside, didn't even know that this was possible in Nix, TIL!

(will be part of my next push)
