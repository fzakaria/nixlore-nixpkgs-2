From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] nixos/networkd: add some missing options
Date: Wed, 08 Mar 2023 02:55:51 +0000
Message-ID: <218721.rc1128915992@nixpkgs.nixlore.dev>
In-Reply-To: <218721.rc1127396292@nixpkgs.nixlore.dev>
References: <218721@nixpkgs.nixlore.dev> <218721.rc1127396292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218721#discussion_r1128915992
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -918,6 +953,465 @@ let
> [...]
> +        ])
> +        (assertValueOneOf "Mode" [ "datagram" "connected" ])
> +        (assertValueOneOf "IgnoreUserspaceMulticastGroup" boolValues)
> +      ];
> +
> +      sectionQDisc = checkUnitConfig "QDisc" [
> +        (assertOnlyFields [
> +          "Parent"

can't immediately see a way to do that. probably best to remove the assert then and hope folks don't trip over it too much.
