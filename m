From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: Add tls option
Date: Tue, 25 Apr 2023 12:12:34 +0000
Message-ID: <227401.rc1176423319@nixpkgs.nixlore.dev>
In-Reply-To: <227401.rc1176342775@nixpkgs.nixlore.dev>
References: <227401@nixpkgs.nixlore.dev> <227401.rc1176342775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227401#discussion_r1176423319
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/maddy.nix b/nixos/modules/services/mail/maddy.nix
> @@ -318,6 +362,15 @@ in {
>          $(primary_domain) = ${cfg.primaryDomain}
>          $(local_domains) = ${toString cfg.localDomains}
>          hostname ${cfg.hostname}
> +
> +        ${if (cfg.tls.loader == "file") then ''
> +          tls file ${toString (
> +            zipListsWith (a: b: a + " " +  b) cfg.tls.certPaths cfg.tls.keyPaths

I think so, yeah. Because for those users who want to use it, the tls option would be practically useless without. And even tho I feel significant affection for structured settings, I'd be fine wit a stringed extraConfig, just to support these use-cases.
