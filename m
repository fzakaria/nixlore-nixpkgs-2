From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensmtpd: add a setgid wrapper for smtpctl
Date: Wed, 10 Jun 2020 02:41:39 +0000
Message-ID: <89962.rc437828329@nixpkgs.nixlore.dev>
In-Reply-To: <89962.rc437722786@nixpkgs.nixlore.dev>
References: <89962@nixpkgs.nixlore.dev> <89962.rc437722786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89962#discussion_r437828329
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/opensmtpd.nix b/nixos/modules/services/mail/opensmtpd.nix
> @@ -101,6 +102,18 @@ in {
> [...]
>  
> +    security.wrappers.smtpctl = {
> +      group = "smtpq";
> +      setgid = true;
> +      source = "${cfg.package}/bin/smtpctl";
> +    };
> +
> +    services.mail.sendmailSetuidWrapper = mkIf cfg.setSendmail {

Done.
