From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fail2ban: add option to enable sending mail
Date: Sat, 15 Aug 2026 04:58:02 +0000
Message-ID: <157364.rc3788540775@nixpkgs.nixlore.dev>
In-Reply-To: <157364.patch.7fdb6f7c3746@nixpkgs.nixlore.dev>
References: <157364@nixpkgs.nixlore.dev> <157364.patch.7fdb6f7c3746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157364#discussion_r3788540775
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -327,6 +354,12 @@ in
>        # Actions
>        banaction   = ${cfg.banaction}
>        banaction_allports = ${cfg.banaction-allports}
> +      ${optionalString cfg.mail.enable ''
> +        # Mail
> +        mta = mail

Is there a particular reason you selected mail instead of sendmail?

I never used it, but a quick search suggests it uses sendmail under the hood, which would allow the mailutils dependency to be removed.
