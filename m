From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nextcloud: Expose more config.php options via Nix module
Date: Wed, 18 May 2022 19:40:53 +0000
Message-ID: <171220.rc876293053@nixpkgs.nixlore.dev>
In-Reply-To: <171220.patch.f7927f8ddb23@nixpkgs.nixlore.dev>
References: <171220@nixpkgs.nixlore.dev> <171220.patch.f7927f8ddb23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171220#discussion_r876293053
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -268,7 +268,14 @@ in {
>      };
> 
> -    config = {
> +    config = let
> +      uiClashWarning = ''
> +        <warning>
> +          <para>Setting this option will prevent changing this via the
> +          Nextcloud UI, but it will still appear editable in the UI.</para>

Actually it doesn't: when messing around in the mail settings, stuff like `mail_domain`/`mail_from_address`/`mail_sendmailmode` appear with the values from the UI in `config.php`. Yes, things from `override.config.php` take precedence, but since all of these settings are optional, this can still cause unwanted side-effects if parts of the config come from the UI and another part from the Nix expression.

Suggestions what to do:

* Force all `mail`-options to be declared if enabled
* Perhaps even write a patch to disable the controls in the UI.

To be frank, I'm not sure anymore if that's a reasonable thing to do. cc @aanderse @nlewo @ajs124 @beardhatcode for opinions.
