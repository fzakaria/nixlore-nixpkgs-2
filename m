From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ddclient: support using forward & backward slash in password
Date: Fri, 03 Dec 2021 12:04:11 +0000
Message-ID: <148417.rc761878854@nixpkgs.nixlore.dev>
In-Reply-To: <148417.patch.f0bd0f3e4c23@nixpkgs.nixlore.dev>
References: <148417@nixpkgs.nixlore.dev> <148417.patch.f0bd0f3e4c23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148417#discussion_r761878854
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ddclient.nix b/nixos/modules/services/networking/ddclient.nix
> @@ -31,7 +31,7 @@ let
>    preStart = ''
>      install ${configFile} /run/${RuntimeDirectory}/ddclient.conf
>      ${lib.optionalString (cfg.configFile == null) (if (cfg.passwordFile != null) then ''
> -      password=$(head -n 1 ${cfg.passwordFile})
> +      password=$(head -n 1 ${cfg.passwordFile} | sed -i 's,/,\\/,g')

`\` should also be escaped.
