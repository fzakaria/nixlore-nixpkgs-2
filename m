From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] logrotate: update to freeform
Date: Thu, 09 Jun 2022 23:27:33 +0000
Message-ID: <162063.rc894035836@nixpkgs.nixlore.dev>
In-Reply-To: <162063.rc893037864@nixpkgs.nixlore.dev>
References: <162063@nixpkgs.nixlore.dev> <162063.rc893037864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162063#discussion_r894035836
X-GitHub-Login: martinetd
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

from logrotate changelog:
```
106:  - remove `-s` from `DEFAULT_MAIL_COMMAND` and improve its documentation (#152)
```
You might be looking at old man page? that dates 3.13.0 (2017)....

looking at the code and not testing I think we're fine, my setup is half broken so it's a pain to test and I'll leave it at code inspection...
