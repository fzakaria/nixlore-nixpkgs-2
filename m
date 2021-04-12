From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add option rejectSSL exposing ssl_reject_handshake
Date: Mon, 12 Apr 2021 23:18:06 +0000
Message-ID: <119186.rc612013704@nixpkgs.nixlore.dev>
In-Reply-To: <119186.rc611619212@nixpkgs.nixlore.dev>
References: <119186@nixpkgs.nixlore.dev> <119186.rc611619212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119186#discussion_r612013704
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -745,20 +748,27 @@ in
> [...]
>        {
> -        assertion = all (conf: with conf;
> -          !(addSSL && (onlySSL || enableSSL)) &&
> -          !(forceSSL && (onlySSL || enableSSL)) &&
> -          !(addSSL && forceSSL)
> +        assertion = all (host: with host;
> +          count id [ addSSL (onlySSL || enableSSL) forceSSL rejectSSL ] <= 1
>          ) (attrValues virtualHosts);

Why do you want it on a single line? I find that much harder to read.
