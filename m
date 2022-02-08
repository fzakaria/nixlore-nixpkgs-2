From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/users+nixos/lightdm: fixed users starting at 1000, and system users below 1000
Date: Tue, 08 Feb 2022 15:55:46 +0000
Message-ID: <153127.rc801789684@nixpkgs.nixlore.dev>
In-Reply-To: <153127.rc801779235@nixpkgs.nixlore.dev>
References: <153127@nixpkgs.nixlore.dev> <153127.rc801779235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153127#discussion_r801789684
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -635,7 +635,7 @@ in {
>            {
>              assertion = let
>                xor = a: b: a && !b || b && !a;
> -              isEffectivelySystemUser = user.isSystemUser || (user.uid != null && user.uid < 500);
> +              isEffectivelySystemUser = user.isSystemUser || (user.uid != null && user.uid < 1000);

Users below 400 are also system users, but they are just static and can be found in here https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/misc/ids.nix.

Yes, used to be normal users, the PR linked in the first message explains this was changed. :)
