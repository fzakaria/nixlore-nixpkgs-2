From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mautrix-facebook: fixes
Date: Sat, 06 Aug 2022 00:06:45 +0000
Message-ID: <185280.rc939452525@nixpkgs.nixlore.dev>
In-Reply-To: <185280.rc939430588@nixpkgs.nixlore.dev>
References: <185280@nixpkgs.nixlore.dev> <185280.rc939430588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185280#discussion_r939452525
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-facebook.nix b/nixos/modules/services/matrix/mautrix-facebook.nix
> @@ -116,6 +122,8 @@ in {
>    };
>  
>    config = mkIf cfg.enable {
> +    users.groups.mautrix-facebook = {};
> +
>      users.users.mautrix-facebook = {
>        group = "mautrix-facebook";

Ah it probably is. I was thinking about when the default `users.users.*.group` was `nobody`. But this isn't applicable here since we explicitly have a group.
