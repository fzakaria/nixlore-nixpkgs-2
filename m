From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `flake.lib.nixosSystem`: Allow `nixpkgs.system` to be set modularly; improve error message
Date: Sun, 10 Jul 2022 07:58:32 +0000
Message-ID: <177012.rc917356289@nixpkgs.nixlore.dev>
In-Reply-To: <177012.rc908467969@nixpkgs.nixlore.dev>
References: <177012@nixpkgs.nixlore.dev> <177012.rc908467969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177012#discussion_r917356289
X-GitHub-Login: alyssais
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

Maybe we could explain when somebody would want to use one or the other?  In particular, push people towards setting `hostPlatform` if they don't need to support 22.05?  Otherwise, people will see this message, set `nixpkgs.system` because it's the first thing mentioned, then have to change it _again_ when we deprecate `nixpkgs.system`.  We could save them that trouble by encouraging them to use `hostPlatform` if they don't need 22.05 support.
