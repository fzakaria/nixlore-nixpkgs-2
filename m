From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `flake.lib.nixosSystem`: Allow `nixpkgs.system` to be set modularly; improve error message
Date: Tue, 28 Jun 2022 13:15:20 +0000
Message-ID: <177012.rc908466326@nixpkgs.nixlore.dev>
In-Reply-To: <177012.patch.acd969a4ddfd@nixpkgs.nixlore.dev>
References: <177012@nixpkgs.nixlore.dev> <177012.patch.acd969a4ddfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177012#discussion_r908466326
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -280,6 +280,11 @@ in
>      system = mkOption {
>        type = types.str;
>        example = "i686-linux";
> +      default =
> +        throwIf
> +          (opt.system.highestPrio == (lib.mkOptionDefault {}).priority)

This is rather ugly. It's cleaner to change the type of `system` to `nullOr str` and having a default of `null` and using `assertions`
