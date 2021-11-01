From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/specialisation: Rephrase in terms of extendModules, noUserModules
Date: Mon, 01 Nov 2021 10:12:21 +0000
Message-ID: <144094.rc740100107@nixpkgs.nixlore.dev>
In-Reply-To: <144094.patch.b5681a7a4096@nixpkgs.nixlore.dev>
References: <144094@nixpkgs.nixlore.dev> <144094.patch.b5681a7a4096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144094#discussion_r740100107
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
> @@ -11,16 +11,10 @@ let
>    # you can provide an easy way to boot the same configuration
>    # as you use, but with another kernel
>    # !!! fix this
> -  children = mapAttrs (childName: childConfig:
> -      (import ../../../lib/eval-config.nix {
> -        inherit lib baseModules specialArgs;
> -        system = config.nixpkgs.initialSystem;

I believe this to have been insufficient for cross compiled NixOS. (which is fixed by this pr, as mentioned)
