From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/appservice-discord: customizable `package`
Date: Fri, 10 Feb 2023 16:54:03 +0000
Message-ID: <215696.rc1103001250@nixpkgs.nixlore.dev>
In-Reply-To: <215696.patch.e391cf368af8@nixpkgs.nixlore.dev>
References: <215696@nixpkgs.nixlore.dev> <215696.patch.e391cf368af8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215696#discussion_r1103001250
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/appservice-discord.nix b/nixos/modules/services/matrix/appservice-discord.nix
> @@ -114,7 +121,7 @@ in {
>  
>        preStart = ''
>          if [ ! -f '${registrationFile}' ]; then
> -          ${pkgs.matrix-appservice-discord}/bin/matrix-appservice-discord \
> +          ${config.package}/bin/matrix-appservice-discord \

This and other references should use `cfg` instead of `config` to refer to this module's configuration.
