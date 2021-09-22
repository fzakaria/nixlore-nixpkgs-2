From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/opensmtpd: Add missing brackets in config
Date: Wed, 22 Sep 2021 19:37:51 +0000
Message-ID: <138989.rc714252541@nixpkgs.nixlore.dev>
In-Reply-To: <138989.patch.f2bf5b52038c@nixpkgs.nixlore.dev>
References: <138989@nixpkgs.nixlore.dev> <138989.patch.f2bf5b52038c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138989#discussion_r714252541
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/opensmtpd.nix b/nixos/modules/services/mail/opensmtpd.nix
> @@ -110,8 +110,9 @@ in {
>        source = "${cfg.package}/bin/smtpctl";
>      };
>  
> -    services.mail.sendmailSetuidWrapper = mkIf cfg.setSendmail
> -      security.wrappers.smtpctl // { program = "sendmail"; };
> +    services.mail.sendmailSetuidWrapper = mkIf cfg.setSendmail (
> +      security.wrappers.smtpctl // { program = "sendmail"; }
> +    );

```suggestion
    services.mail.sendmailSetuidWrapper = mkIf cfg.setSendmail
      (security.wrappers.smtpctl // { program = "sendmail"; });
```
