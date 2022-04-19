From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Tue, 19 Apr 2022 20:25:39 +0000
Message-ID: <169296.rc853457715@nixpkgs.nixlore.dev>
In-Reply-To: <169296.rc853433614@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev> <169296.rc853433614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#discussion_r853457715
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20075,16 +20089,27 @@ with pkgs;
>      qt5 = qt515;
>    });
>  
> +  libsForQt63 = recurseIntoAttrs (import ./qt6-packages.nix {

+1

maybe add a (temporary) alias?

```nix
{
  libsForQt6 =
    builtins.trace "warning: `pkgs.libsForQt6' has been renamed to `pkgs.qt6Packages'."
    qt6Packages;
```
