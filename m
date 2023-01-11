From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] catppuccin-papirus-folders: init at unstable-2022-12-04
Date: Wed, 11 Jan 2023 16:03:35 +0000
Message-ID: <207211.rc1067175629@nixpkgs.nixlore.dev>
In-Reply-To: <207211.r1244186836@nixpkgs.nixlore.dev>
References: <207211@nixpkgs.nixlore.dev> <207211.r1244186836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207211#discussion_r1067175629
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/catppuccin-papirus-folders/default.nix b/pkgs/data/icons/catppuccin-papirus-folders/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  validFlavors = [ "latte" "frappe" "macchiato" "mocha" ];
> +  pname = "catppuccin-papirus-folders";
> +in
> +lib.checkListOfEnum "${pname}: accent color" validAccents [ accent ]
> +  lib.checkListOfEnum "${pname}: flavor"
> +  validFlavors [ flavor ]
> +  stdenvNoCC.mkDerivation
> +rec {

```suggestion
lib.checkListOfEnum "${pname}: accent color" validAccents [ accent ]
lib.checkListOfEnum "${pname}: flavor" validFlavors [ flavor ]

stdenvNoCC.mkDerivation {
```

Indenting could be clearer (I stole this indenting from another random icon theme derivation which did something similar)
