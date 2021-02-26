From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libayatana-appindicator: Make multi output
Date: Fri, 26 Feb 2021 18:38:13 +0000
Message-ID: <114483.rc583840775@nixpkgs.nixlore.dev>
In-Reply-To: <114483.patch.33f54b0ecaa1@nixpkgs.nixlore.dev>
References: <114483@nixpkgs.nixlore.dev> <114483.patch.33f54b0ecaa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114483#discussion_r583840775
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libayatana-appindicator/default.nix b/pkgs/development/libraries/libayatana-appindicator/default.nix
> @@ -26,12 +26,19 @@ stdenv.mkDerivation rec {
> [...]
> +    ];
>  
>    propagatedBuildInputs =
> -    lib.lists.optionals (gtkVersion == "2") [ gtk2 libdbusmenu-gtk2 ]
> -    ++ lib.lists.optionals (gtkVersion == "3") [ gtk3 libdbusmenu-gtk3 ];
> +    lib.lists.optional (gtkVersion == "2") libdbusmenu-gtk2
> +    lib.lists.optional (gtkVersion == "3") libdbusmenu-gtk3
> +    ;

```suggestion
    lib.lists.optional (gtkVersion == "2") libdbusmenu-gtk2
    ++ lib.lists.optional (gtkVersion == "3") libdbusmenu-gtk3;
```
