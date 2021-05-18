From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/swap: add discardPolicy option
Date: Tue, 18 May 2021 12:18:04 +0000
Message-ID: <107728.rc634321020@nixpkgs.nixlore.dev>
In-Reply-To: <107728.rc634244945@nixpkgs.nixlore.dev>
References: <107728@nixpkgs.nixlore.dev> <107728.rc634244945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107728#discussion_r634321020
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
> @@ -114,6 +114,18 @@ let
> [...]
> +        default = null;
> +        example = "once";
> +        type = types.nullOr (types.enum ["once" "pages" "both" ]);
> +        description = ''
> +        Specify the discard policy for the swap device. If "once", then the whole swap space is
> +        discarded at swapon invocation. If "pages", asynchronous discard on freed pages is performed,
> +        before returning to the available pages pool. With "both", both policies are activated.  See
> +        swapon(8) for more information.

The main problem was the lack of indentation, but yes I also wrapped it to 80 characters.
There's no real rule:
https://logs.nix.samueldr.com/nixos-dev/2021-05-18#1621331047-1621331140;
