From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.evalModules: Add extendModules and type to result
Date: Fri, 29 Oct 2021 13:11:55 +0000
Message-ID: <143207.rc739220654@nixpkgs.nixlore.dev>
In-Reply-To: <143207.patch.0b0d2637fca9@nixpkgs.nixlore.dev>
References: <143207@nixpkgs.nixlore.dev> <143207.patch.0b0d2637fca9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143207#discussion_r739220654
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

I'm pretty sure this broke cross-compiled specialisations before.
