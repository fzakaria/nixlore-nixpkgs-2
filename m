From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/users+nixos/lightdm: fixed users starting at 1000, and system users below 1000
Date: Tue, 08 Feb 2022 16:06:47 +0000
Message-ID: <153127.rc801801619@nixpkgs.nixlore.dev>
In-Reply-To: <153127.rc801779235@nixpkgs.nixlore.dev>
References: <153127@nixpkgs.nixlore.dev> <153127.rc801779235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153127#discussion_r801801619
X-GitHub-Login: 06kellyjac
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

:+1: ok, I think it should remain "(below X)" in the docs above on L99 so "(below 1000)", or the docs above should distinctly mention below 400 are statically reserved
