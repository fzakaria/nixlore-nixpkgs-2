From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/users-group: Add 'homeMode' option.
Date: Sat, 14 May 2022 09:37:47 +0000
Message-ID: <168168.rc872958239@nixpkgs.nixlore.dev>
In-Reply-To: <168168.rc871040556@nixpkgs.nixlore.dev>
References: <168168@nixpkgs.nixlore.dev> <168168.rc871040556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168168#discussion_r872958239
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -139,6 +139,12 @@ let
>          description = "The user's home directory.";
>        };
>  
> +      homeMode = mkOption {
> +        type = types.strMatching "[0-7]{1,5}";

According to the `chmod` man page there is a case where a fifth digit is required:
```
For directories chmod preserves set-user-ID and set-group-ID  bits  un‐
less  you  explicitly specify otherwise.  You can set or clear the bits
with symbolic modes like u+s and g-s.  To clear these bits for directo‐
ries  with  a  numeric  mode  requires  an additional leading zero like
 00755, leading minus like -6000, or leading equals like =755.
```
