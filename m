From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-generate-config: Add nixpkgs.hostPlatform to hardware-configuration.nix
Date: Wed, 15 Jun 2022 05:29:44 +0000
Message-ID: <177672.rc897549683@nixpkgs.nixlore.dev>
In-Reply-To: <177672.patch.c9fea8c03cd7@nixpkgs.nixlore.dev>
References: <177672@nixpkgs.nixlore.dev> <177672.patch.c9fea8c03cd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177672#discussion_r897549683
X-GitHub-Login: Ericson2314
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

```nix
let explanation = "If you set hostPlatform, you must only define hostPlatform and/or buildPlatform, but none of the legacy options (localSystem crossSystem or system)";
```
```suggestion
        message = ''do not set crossSystem with hostPlatform. ${explanation}";
```
