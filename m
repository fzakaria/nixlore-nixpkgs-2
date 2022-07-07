From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `flake.lib.nixosSystem`: Allow `nixpkgs.system` to be set modularly; improve error message
Date: Thu, 07 Jul 2022 15:34:23 +0000
Message-ID: <177012.rc916015549@nixpkgs.nixlore.dev>
In-Reply-To: <177012.rc908467969@nixpkgs.nixlore.dev>
References: <177012@nixpkgs.nixlore.dev> <177012.rc908467969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177012#discussion_r916015549
X-GitHub-Login: roberth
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
> +          ''The option ${opt.system} has not been set. Please set ${opt.hostPlatform} instead. Note that nixos-generate-config will set it in hardware-configuration.nix.''

@infinisil Could you review again?

I've taken into account your feedback that it's ok to set `system`.
Setting `hostPlatform` is the default solution for an unset `system` in the case of `nixos-generate-config`-based configurations, so this should be mentioned. Eventually we can deprecate `system` and get rid of this complexity.

The new message is:

`The option nixpkgs.system has not been set. Please set it, or set nixpkgs.hostPlatform instead. Note that recent versions of nixos-generate-config will set the latter for you in hardware-configuration.nix.`
