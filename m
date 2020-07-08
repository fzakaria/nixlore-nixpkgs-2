From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/networkd: update options
Date: Wed, 08 Jul 2020 18:37:53 +0000
Message-ID: <91960.rc451749852@nixpkgs.nixlore.dev>
In-Reply-To: <91960.patch.70407f09da97@nixpkgs.nixlore.dev>
References: <91960@nixpkgs.nixlore.dev> <91960.patch.70407f09da97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91960#discussion_r451749852
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -8,359 +8,730 @@ let
> [...]
> +        (assertValueOneOf "LargeReceiveOffload" boolValues)
> +        (assertInt "RxChannels")
> +        # The following checks won't work on nix <= 2.2
> +        # see https://github.com/NixOS/nix/pull/2378
> +        #
> +        # Add this again when we'll have drop the
> +        # nix < 2.2 support.
> +        # (assertRange "RxChannels" 1 4294967295)

See `lib/minver.nix`, we now have Nix 2.2 as minimum version.
