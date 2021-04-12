From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add option rejectSSL exposing ssl_reject_handshake
Date: Mon, 12 Apr 2021 23:08:41 +0000
Message-ID: <119186.rc612010297@nixpkgs.nixlore.dev>
In-Reply-To: <119186.rc611619212@nixpkgs.nixlore.dev>
References: <119186@nixpkgs.nixlore.dev> <119186.rc611619212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119186#discussion_r612010297
X-GitHub-Login: SuperSandro2000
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

I didn't put the entire assert together on the first try because it is to long and complex to overlook at first sight but that could also be the github diff GUI.
