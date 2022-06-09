From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] logrotate: update to freeform
Date: Thu, 09 Jun 2022 03:56:01 +0000
Message-ID: <162063.rc893046164@nixpkgs.nixlore.dev>
In-Reply-To: <162063.rc893037864@nixpkgs.nixlore.dev>
References: <162063@nixpkgs.nixlore.dev> <162063.rc893037864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162063#discussion_r893046164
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

hm, this comes straight from what we had in the package, from the recent diff:
```
-  ] ++ lib.optionals (mailutils != null) [
-    "--with-default-mail-command=${mailutils}/bin/mail"
   ];
```
So if this doesn't work then it's likely sending mails from logrotate never worked...

I'll admit I never tested either myself, I'll give it a try this weekend unless someone beats me to it.
