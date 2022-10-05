From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] services.openssh: support freeform settings
Date: Wed, 05 Oct 2022 14:05:20 +0000
Message-ID: <193757.rc987964744@nixpkgs.nixlore.dev>
In-Reply-To: <193757.patch.c1078e1720db@nixpkgs.nixlore.dev>
References: <193757@nixpkgs.nixlore.dev> <193757.patch.c1078e1720db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193757#discussion_r987964744
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -12,8 +12,23 @@ let
> [...]
> +  /* reports boolean as yes / no and dont use the "=" operator
> +  */
> +  mkValueStringSshd = v:
> +        if isInt           v then toString v
> +        else if isString   v then v
> +        else if true  ==   v then "yes"
> +        else if false ==   v then "no"
> +        else if isSecret   v then hashString "sha256" v._secret

Function isSecret is not defined in this file. For which ssh configuration should we use this type?
