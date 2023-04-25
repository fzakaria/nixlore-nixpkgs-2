From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: Add tls option
Date: Tue, 25 Apr 2023 10:54:12 +0000
Message-ID: <227401.rc1176346762@nixpkgs.nixlore.dev>
In-Reply-To: <227401.patch.616ba4ae5cad@nixpkgs.nixlore.dev>
References: <227401@nixpkgs.nixlore.dev> <227401.patch.616ba4ae5cad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227401#discussion_r1176346762
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/maddy.nix b/nixos/modules/services/mail/maddy.nix
> @@ -318,6 +362,15 @@ in {
> [...]
>          hostname ${cfg.hostname}
> +
> +        ${if (cfg.tls.loader == "file") then ''
> +          tls file ${toString (
> +            zipListsWith (a: b: a + " " +  b) cfg.tls.certPaths cfg.tls.keyPaths
> +          )}
> +        '' else ''
> +          tls off

I don't think this is a good idea as a default fallback. Since the module doesn't (yet?) implement the `tls.loader.acme`, a situation is possible where a user may want to use that instead of the file loader, but the module will always put the `tls off` in the config. I would see this as a possible source for breakage, since previously, this was only on the default/example config and not fixed in the final config.
