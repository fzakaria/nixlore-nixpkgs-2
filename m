From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5: move excludePackages option for consistency
Date: Wed, 15 Mar 2023 21:54:58 +0000
Message-ID: <221376.rc1137813853@nixpkgs.nixlore.dev>
In-Reply-To: <221376.patch.62b3fd5fd2f2@nixpkgs.nixlore.dev>
References: <221376@nixpkgs.nixlore.dev> <221376.patch.62b3fd5fd2f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221376#discussion_r1137813853
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
> @@ -81,99 +81,101 @@ let
> [...]
> +        example = literalExpression "[ pkgs.plasma5Packages.oxygen ]";
> +      };
>    };
>  
>    imports = [
>      (mkRemovedOptionModule [ "services" "xserver" "desktopManager" "plasma5" "enableQt4Support" ] "Phonon no longer supports Qt 4.")
>      (mkRenamedOptionModule [ "services" "xserver" "desktopManager" "kde5" ] [ "services" "xserver" "desktopManager" "plasma5" ])
> +    (mkRemovedOptionModule [ "services" "xserver" "desktopManager" "plasma5" "excludePackages" ] [ "environment" "plasma5" "excludePackages" ])

```suggestion
    (mkRenamedOptionModule [ "services" "xserver" "desktopManager" "plasma5" "excludePackages" ] [ "environment" "plasma5" "excludePackages" ])
```
