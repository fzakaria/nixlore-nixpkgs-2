From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] logrotate: update to freeform
Date: Mon, 13 Jun 2022 09:33:03 +0000
Message-ID: <162063.rc895518797@nixpkgs.nixlore.dev>
In-Reply-To: <162063.rc893037864@nixpkgs.nixlore.dev>
References: <162063@nixpkgs.nixlore.dev> <162063.rc893037864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162063#discussion_r895518797
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
> @@ -86,23 +89,113 @@ let
> [...]
> +              false
> +      fi
> +    '';
> +  };
> +
> +  mailOption =
> +    if foldr (n: a: a || n ? mail) false (attrValues cfg.settings)
> +    then "--mail=${pkgs.mailutils}/bin/mail"

Yes, I think you are correct.
I was looking at https://linux.die.net/man/8/logrotate, which is what `man configuration.nix` pointed me at, but it seems that this man page is not up-to-date.
