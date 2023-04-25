From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: Add tls option
Date: Tue, 25 Apr 2023 10:49:54 +0000
Message-ID: <227401.rc1176342775@nixpkgs.nixlore.dev>
In-Reply-To: <227401.patch.616ba4ae5cad@nixpkgs.nixlore.dev>
References: <227401@nixpkgs.nixlore.dev> <227401.patch.616ba4ae5cad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227401#discussion_r1176342775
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

What about either adding `protocols`, `ciphers` and `curves` or `extraConfig` to support those? Even with [the docs stating](https://maddy.email/reference/tls/) that they are only for advanced users, I think the module should _allow_ those wo want/need it to configure that.
