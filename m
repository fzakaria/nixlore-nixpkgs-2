From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ddclient: support using forward & backward slash in password
Date: Sat, 04 Dec 2021 14:36:20 +0000
Message-ID: <148417.rc762432502@nixpkgs.nixlore.dev>
In-Reply-To: <148417.rc762406508@nixpkgs.nixlore.dev>
References: <148417@nixpkgs.nixlore.dev> <148417.rc762406508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148417#discussion_r762432502
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ddclient.nix b/nixos/modules/services/networking/ddclient.nix
> @@ -31,8 +31,8 @@ let
>    preStart = ''
>      install ${configFile} /run/${RuntimeDirectory}/ddclient.conf
>      ${lib.optionalString (cfg.configFile == null) (if (cfg.passwordFile != null) then ''
> -      password=$(head -n 1 ${cfg.passwordFile})
> -      sed -i "s/^password=$/password=$password/" /run/${RuntimeDirectory}/ddclient.conf
> +      password=$(printf "%q" "$(head -n 1 "${cfg.passwordFile}")")
> +      sed -i "s|^password=$|password=$password|" /run/${RuntimeDirectory}/ddclient.conf

Thank you. Perhaps you or someone else with more insight than me could address this issues in a new PR?
