From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: Add tls option
Date: Mon, 01 May 2023 16:57:21 +0000
Message-ID: <227401.rc1181719235@nixpkgs.nixlore.dev>
In-Reply-To: <227401.patch.616ba4ae5cad@nixpkgs.nixlore.dev>
References: <227401@nixpkgs.nixlore.dev> <227401.patch.616ba4ae5cad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227401#discussion_r1181719235
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/maddy.nix b/nixos/modules/services/mail/maddy.nix
> @@ -318,6 +390,17 @@ in {
>          $(primary_domain) = ${cfg.primaryDomain}
>          $(local_domains) = ${toString cfg.localDomains}
>          hostname ${cfg.hostname}
> +
> +        ${if (cfg.tls.loader == "file") then ''
> +          tls file ${concatStringsSep " " (
> +            map (x: x.certPath + " " + x.keyPath
> +          ) cfg.tls.certificates)} ${optionalString (cfg.tls.extraConfig != null) ''

Or just don't check if it's set and always include the empty parentheses?
```suggestion
          ) cfg.tls.certificates)} ${optionalString (cfg.tls.extraConfig != "") ''
```
