From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ddclient: support using forward & backward slash in password
Date: Fri, 03 Dec 2021 19:02:28 +0000
Message-ID: <148417.rc762176654@nixpkgs.nixlore.dev>
In-Reply-To: <148417.rc762152216@nixpkgs.nixlore.dev>
References: <148417@nixpkgs.nixlore.dev> <148417.rc762152216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148417#discussion_r762176654
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ddclient.nix b/nixos/modules/services/networking/ddclient.nix
> @@ -31,7 +31,7 @@ let
>    preStart = ''
>      install ${configFile} /run/${RuntimeDirectory}/ddclient.conf
>      ${lib.optionalString (cfg.configFile == null) (if (cfg.passwordFile != null) then ''
> -      password=$(head -n 1 ${cfg.passwordFile})
> +      password=$(head -n 1 ${cfg.passwordFile} | sed 's,\\,\\\\,g' | sed 's,/,\\/,g')

printf %q should handle all special chars, not just the slashes. Why not use it? (You resolved the conversation without comment or code change.)
