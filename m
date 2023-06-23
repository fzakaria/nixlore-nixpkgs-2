From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/doc: dedocbookify
Date: Fri, 23 Jun 2023 12:42:54 +0000
Message-ID: <237557.rc1239771112@nixpkgs.nixlore.dev>
In-Reply-To: <237557.rc1239638042@nixpkgs.nixlore.dev>
References: <237557@nixpkgs.nixlore.dev> <237557.rc1239638042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237557#discussion_r1239771112
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -134,11 +134,6 @@ let
>              ${if prefix == []
>                then null  # unset => visible
>                else "internal"} = true;
> -            # TODO: hidden during the markdown transition to not expose downstream
> -            # users of the docs infra to markdown if they're not ready for it.
> -            # we don't make this visible conditionally because it can impact
> -            # performance (https://github.com/NixOS/nixpkgs/pull/208407#issuecomment-1368246192)
> -            visible = false;

I'd also much prefer that, but I'm not sure exactly what needs to happen and I don't have the energy to figure it out. You made suggestions in https://github.com/nix-community/home-manager/issues/3680#issuecomment-1441034340 , do you want to try to open a MR at https://gitlab.com/rycee/nmd/ so that we can check if it resolves the breakage, now that we have a [reproducer](https://github.com/nix-community/home-manager/issues/4142#issuecomment-1604044156)?
