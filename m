From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: `tls.loader` add acme support, add secrets option
Date: Mon, 08 May 2023 10:35:12 +0000
Message-ID: <230120.rc1187291664@nixpkgs.nixlore.dev>
In-Reply-To: <230120.patch.d1e34ecb452d@nixpkgs.nixlore.dev>
References: <230120@nixpkgs.nixlore.dev> <230120.patch.d1e34ecb452d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230120#discussion_r1187291664
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/maddy.nix b/nixos/modules/services/mail/maddy.nix
> @@ -391,6 +411,8 @@ in {
>            ) cfg.tls.certificates)} ${optionalString (cfg.tls.extraConfig != "") ''
>              { ${cfg.tls.extraConfig} }
>            ''}
> +        '' else if (cfg.tls.loader == "acme") then ''
> +          tls acme { ${cfg.tls.extraConfig} }

Having some sort of code generation that does more than just putting the extraConfig in would be nice. For example challenge, agreed, store path, hostname would be examples of options, I'd like to see available via nix options.

And we _need_ to address secrets handling. Just putting the DNS API Keys into the config isn't a good idea. With maddy, it's possibly to load variables from environment variables: https://maddy.email/reference/config-syntax/#environment-variables
Because the various DNS providers require different secrets (most a api_key, some username + password and so on), we could maybe have something around the lines of `maddy.secrets.MY_SECRET_NAME = "/run/mysecret";`, load them to environment variables in the startup script and add a note for users on the `{env:MY_SECRET_NAME}` syntax in the description.
