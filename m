From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] nixos/networkd: add some missing options
Date: Wed, 08 Mar 2023 20:18:14 +0000
Message-ID: <218721.rc1129980137@nixpkgs.nixlore.dev>
In-Reply-To: <218721.rc1127396292@nixpkgs.nixlore.dev>
References: <218721@nixpkgs.nixlore.dev> <218721.rc1127396292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218721#discussion_r1129980137
X-GitHub-Login: apfelkuchen6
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

I'll leave it without check then. Since the section only takes two options and people using it probably have the `systemd.network` manpage open anyway, it probably won't cause too many issues
