From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chntpw: Fix build on macos
Date: Thu, 21 Apr 2022 14:53:20 +0000
Message-ID: <169560.rc855277623@nixpkgs.nixlore.dev>
In-Reply-To: <169560.patch.3ace2795b393@nixpkgs.nixlore.dev>
References: <169560@nixpkgs.nixlore.dev> <169560.patch.3ace2795b393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169560#discussion_r855277623
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/chntpw/default.nix b/pkgs/tools/security/chntpw/default.nix
> @@ -27,6 +26,6 @@ stdenv.mkDerivation rec {
>      description = "An utility to reset the password of any user that has a valid local account on a Windows system";
>      maintainers = with lib.maintainers; [ deepfire ];
>      license = licenses.gpl2;
> -    platforms = with lib.platforms; linux;
> +    platforms = with lib.platforms; [ linux darwin "aarch64-darwin" ];

This would generated nested lists.

the following would be right
```suggestion
    platforms = with lib.platforms; linux ++ darwin ++ [ "aarch64-darwin" ];
```

but darwin is duplicated

```suggestion
    platforms = with lib.platforms; linux ++ darwin;
```

and linux + darwin is unix

```suggestion
    platforms = lib.platforms.unix;
```
