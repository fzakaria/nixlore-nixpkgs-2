From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: fix assertion on IPMasquerade
Date: Thu, 20 Jan 2022 12:37:47 +0000
Message-ID: <155854.rc788722744@nixpkgs.nixlore.dev>
In-Reply-To: <155854.patch.9bfb803dce4b@nixpkgs.nixlore.dev>
References: <155854@nixpkgs.nixlore.dev> <155854.patch.9bfb803dce4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155854#discussion_r788722744
X-GitHub-Login: pennae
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

taken from the `systemd.network` manpage:

> Note. Any positive boolean values such as "yes" or "true" are now deprecated. Please use one of the values in the above.

that reads like the values are still allowed. we probably shouldn't be more restrictive than systemd here until systemd fully removes the deprecated values.
maybe?
```suggestion
        (assertValueOneOf "IPMasquerade" (boolValues ++ ["ipv4" "ipv6" "both"]))
```
