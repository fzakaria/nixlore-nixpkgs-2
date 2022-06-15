From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-generate-config: Add nixpkgs.hostPlatform to hardware-configuration.nix
Date: Wed, 15 Jun 2022 11:28:30 +0000
Message-ID: <177672.rc897863084@nixpkgs.nixlore.dev>
In-Reply-To: <177672.rc897549683@nixpkgs.nixlore.dev>
References: <177672@nixpkgs.nixlore.dev> <177672.rc897549683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177672#discussion_r897863084
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -244,6 +304,21 @@ in
>            message = "The NixOS nixpkgs.pkgs option was set to a Nixpkgs invocation that compiles to target system ${pkgsSystem} but NixOS was configured for system ${nixosExpectedSystem} via NixOS option ${nixosOption}. The NixOS system settings must match the Nixpkgs target system.";
>          }
>        )
> +      {
> +        # soft deprecate crossSystem when hostPlatform is set
> +        assertion = opt.hostPlatform.isDefined -> !opt.crossSystem.isDefined;
> +        message = "If you set hostPlatform, you must only define hostPlatform and/or buildPlatform, but none of the legacy options such as crossSystem.";

Done. It's a single assertion message now. See `test.nix`.
