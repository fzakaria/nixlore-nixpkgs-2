From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `flake.lib.nixosSystem`: Allow `nixpkgs.system` to be set modularly; improve error message
Date: Tue, 28 Jun 2022 13:29:10 +0000
Message-ID: <177012.rc908481869@nixpkgs.nixlore.dev>
In-Reply-To: <177012.rc908467969@nixpkgs.nixlore.dev>
References: <177012@nixpkgs.nixlore.dev> <177012.rc908467969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177012#discussion_r908481869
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

Setting `system` is still valid for now, as we can't start an ecosystem-wide change without first making the new way widely available. Even adding a warning will cause annoyance as 2nd-party repos can not implement the change without breaking 22.05 support. So this will take time. We can consider this for 23.05, and unstable in January when 22.05 is EOL.

I've put in place migration logic for such changes, but I didn't use it here because the implementation is complicated enough as it is. See https://github.com/NixOS/release-wiki/issues/31.
We could add such a warning in advance with `isInOldestRelease`, but I'm hesitant to automate this before this has ecosystem support.
