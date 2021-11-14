From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Implement overrideAttrs that composes with buildEnv/withExtensions
Date: Sun, 14 Nov 2021 21:36:59 +0000
Message-ID: <144564.rc748913179@nixpkgs.nixlore.dev>
In-Reply-To: <144564.patch.968d18045263@nixpkgs.nixlore.dev>
References: <144564@nixpkgs.nixlore.dev> <144564.patch.968d18045263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144564#discussion_r748913179
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
> @@ -129,10 +141,20 @@ let
>              passthru = php.passthru // {
>                buildEnv = mkBuildEnv allArgs allExtensionFunctions;
>                withExtensions = mkWithExtensions allArgs allExtensionFunctions;
> +              overrideAttrs =
> +                f:
> +                let
> +                  newPhpAttrsOverrides = composeOverrides (filteredArgs.phpAttrsOverrides or (attrs: { })) f;
> +                  php = (generic (filteredArgs // { phpAttrsOverrides = newPhpAttrsOverrides; }));

```suggestion
                  php = generic (filteredArgs // { phpAttrsOverrides = newPhpAttrsOverrides; });
```
