From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Tue, 19 Apr 2022 19:51:51 +0000
Message-ID: <169296.rc853433614@nixpkgs.nixlore.dev>
In-Reply-To: <169296.patch.33775ec9a217@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev> <169296.patch.33775ec9a217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#discussion_r853433614
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20075,16 +20089,27 @@ with pkgs;
>      qt5 = qt515;
>    });
>  
> +  libsForQt63 = recurseIntoAttrs (import ./qt6-packages.nix {

It's an unfortunate historical accident that we have `libsForQt5`, but `pythonPackages`, `perlPackages`, `haskellPackages`, etc. We should take the chance to correct this for Qt 6!

```suggestion
  qt6Packages = recurseIntoAttrs (import ./qt6-packages.nix {
```
