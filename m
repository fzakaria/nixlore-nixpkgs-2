From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: fix assertion on IPMasquerade
Date: Thu, 20 Jan 2022 12:39:20 +0000
Message-ID: <155854.rc788723874@nixpkgs.nixlore.dev>
In-Reply-To: <155854.rc788722744@nixpkgs.nixlore.dev>
References: <155854@nixpkgs.nixlore.dev> <155854.rc788722744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155854#discussion_r788723874
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -513,7 +513,7 @@ let
>          (assertValueOneOf "EmitLLDP" (boolValues ++ ["nearest-bridge" "non-tpmr-bridge" "customer-bridge"]))
>          (assertValueOneOf "DNSDefaultRoute" boolValues)
>          (assertValueOneOf "IPForward" (boolValues ++ ["ipv4" "ipv6"]))
> -        (assertValueOneOf "IPMasquerade" boolValues)
> +        (assertValueOneOf "IPMasquerade" ["ipv4" "ipv6" "both" "no"])

Yes, it makes sense.
