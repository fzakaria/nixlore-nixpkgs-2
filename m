From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cfdyndns: add option to use CF token
Date: Thu, 07 Sep 2023 01:35:54 +0000
Message-ID: <253728.rc1317989699@nixpkgs.nixlore.dev>
In-Reply-To: <253728.patch.7e2d28c221a9@nixpkgs.nixlore.dev>
References: <253728@nixpkgs.nixlore.dev> <253728.patch.7e2d28c221a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253728#discussion_r1317989699
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/cfdyndns.nix b/nixos/modules/services/misc/cfdyndns.nix
> @@ -55,12 +64,15 @@ in
> [...]
>          CLOUDFLARE_RECORDS="${concatStringsSep "," cfg.records}";
>        };
>        script = ''
>          ${optionalString (cfg.apikeyFile != null) ''
>            export CLOUDFLARE_APIKEY="$(cat ${escapeShellArg cfg.apikeyFile})"
> +          export CLOUDFLARE_EMAIL="${cfg.email}"
> +        ''}
> +        ${optionalString (cfg.apiTokenFile != null) ''

What will be used if both `apikeyFile` and `apiTokenFile` are set?  Should we add an assertion to make sure only one of them is set to reduce confusing?
