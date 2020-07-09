From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/networkd: update options
Date: Thu, 09 Jul 2020 07:36:41 +0000
Message-ID: <91960.rc452022260@nixpkgs.nixlore.dev>
In-Reply-To: <91960.rc451749852@nixpkgs.nixlore.dev>
References: <91960@nixpkgs.nixlore.dev> <91960.rc451749852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91960#discussion_r452022260
X-GitHub-Login: datafoo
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

Good, I can fix that.
