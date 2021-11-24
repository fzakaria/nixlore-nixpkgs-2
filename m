From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipfs: add pinContentIDList option
Date: Wed, 24 Nov 2021 18:55:07 +0000
Message-ID: <147050.rc756351540@nixpkgs.nixlore.dev>
In-Reply-To: <147050.rc756045157@nixpkgs.nixlore.dev>
References: <147050@nixpkgs.nixlore.dev> <147050.rc756045157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147050#discussion_r756351540
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
> @@ -236,7 +242,31 @@ in
> [...]
> +        cidPinList = lib.mkIf
> +          (builtins.isList cfg.pinContentIDList)
> +          (
> +            lib.concatStringsSep
> +              "\n"
> +              (
> +                map
> +                  (x: "ipfs pin add ${x} &")

This is probably still fine - some of the [All Systems Go!](https://all-systems-go.io/) participants mention they run A LOT of these units. Let's make each pin an individual unit, It's less costly.

Especially in the case of a lot of pins existing, and the addition of another one, we don't fork away all these `ipfs pin…` commands for stuff that's already pinned.
