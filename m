From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: `tls.loader` add acme support, add secrets option
Date: Mon, 08 May 2023 10:36:22 +0000
Message-ID: <230120.rc1187292612@nixpkgs.nixlore.dev>
In-Reply-To: <230120.patch.d1e34ecb452d@nixpkgs.nixlore.dev>
References: <230120@nixpkgs.nixlore.dev> <230120.patch.d1e34ecb452d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230120#discussion_r1187292612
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

I am not sure if this is the correct syntax? Looking at https://maddy.email/reference/tls-acme/#dns-providers, the `tls.loader.acme local_tls` examples does look a bit different (and I can't see any reference to the `local_tls` or any usage of the tls introduced by acme in here)
