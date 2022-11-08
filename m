From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smtp-to-telegram: init at 2f1167e
Date: Tue, 08 Nov 2022 00:00:05 +0000
Message-ID: <98933.rc1016014048@nixpkgs.nixlore.dev>
In-Reply-To: <98933.patch.8e135684a020@nixpkgs.nixlore.dev>
References: <98933@nixpkgs.nixlore.dev> <98933.patch.8e135684a020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98933#discussion_r1016014048
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/smtp-to-telegram.nix b/nixos/modules/services/mail/smtp-to-telegram.nix
> @@ -0,0 +1,113 @@
> [...]
> +
> +      telegramApiPrefix = mkOption {
> +        type = types.str;
> +        default = "https://api.telegram.org/";
> +        description = "Telegram API's URL; must end with a slash.";
> +      };
> +
> +      telegramBotToken = mkOption {

This will be placed in plain text in the nix store which is publicly readable. We should use a secret file instead.
