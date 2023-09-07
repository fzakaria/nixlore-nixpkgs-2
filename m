From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cfdyndns: add option to use CF token
Date: Thu, 07 Sep 2023 02:52:29 +0000
Message-ID: <253728.rc1318028028@nixpkgs.nixlore.dev>
In-Reply-To: <253728.rc1317989699@nixpkgs.nixlore.dev>
References: <253728@nixpkgs.nixlore.dev> <253728.rc1317989699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253728#discussion_r1318028028
X-GitHub-Login: nrdxp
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

Well it depends on the implementation. In the current package in nixpkgs, the Rust binary prefers the api key, email combo, and will use it if both are present. In my recent [refactor](https://github.com/nrdxp/cfdyndns), the opposite is true and the token is prefered.

Either way, it won't hurt anything and nothing will break, but perhaps an assert would be a nicety; by no means essential though.
