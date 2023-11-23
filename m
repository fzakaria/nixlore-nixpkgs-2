From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add network library with IPv4 conversion functions.
Date: Thu, 23 Nov 2023 00:52:17 +0000
Message-ID: <258250.rc1402830051@nixpkgs.nixlore.dev>
In-Reply-To: <258250.patch.adb22cf69f2a@nixpkgs.nixlore.dev>
References: <258250@nixpkgs.nixlore.dev> <258250.patch.adb22cf69f2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258250#discussion_r1402830051
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network.nix b/lib/network.nix
> @@ -0,0 +1,317 @@
> [...]
> +
> +  Type: cidrToBitMask :: String -> Int
> +
> +  Examples:
> +    cidrToBitMask "192.168.70.9/15"
> +    => 15
> +  */
> +  cidrToBitMask = cidr: let

How certain are you about the term *bitmask*? I would expect `"11111111111111110000000000000000"`.

In IPv6 lingo that number after the slash is named *prefix length*.
