From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] logrotate: update to freeform
Date: Thu, 09 Jun 2022 03:31:54 +0000
Message-ID: <162063.rc893037864@nixpkgs.nixlore.dev>
In-Reply-To: <162063.patch.829c611b489f@nixpkgs.nixlore.dev>
References: <162063@nixpkgs.nixlore.dev> <162063.patch.829c611b489f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162063#discussion_r893037864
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

Again, sorry for the late comment, but shouldn't this be something like:
```Nix
if /* ... */
then "\"--mail=${pkgs.mailutils}/bin/mail -s\""
else ""
```
i.e., shouldn't the `-s` argument be specified?

The `logrotate` man page says (about the `--mail` option):
> This command should accept two arguments: 1) the subject of the message, and 2) the recipient.
> (...)
> The default mail command is `/bin/mail -s`.

Please note that I haven't actually tested sending mail, though (neither with nor without the `-s` option).
