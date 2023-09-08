From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cfdyndns: add option to use CF token
Date: Fri, 08 Sep 2023 00:10:31 +0000
Message-ID: <253728.rc1319223975@nixpkgs.nixlore.dev>
In-Reply-To: <253728.rc1317989699@nixpkgs.nixlore.dev>
References: <253728@nixpkgs.nixlore.dev> <253728.rc1317989699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253728#discussion_r1319223975
X-GitHub-Login: colemickens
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

I _am_ jetlagged, and I don't want to call you senile... but... according to the blame, it was at least 2 years ago :smile: https://github.com/colemickens/cfdyndns/blame/31d576a3700989fe7533081b238154289eab84e2/src/main.rs#L42-L55
