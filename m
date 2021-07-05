From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sfm: fix build with custom config
Date: Mon, 05 Jul 2021 18:50:12 +0000
Message-ID: <128826.rc664089335@nixpkgs.nixlore.dev>
In-Reply-To: <128826.patch.8bc38e431c0e@nixpkgs.nixlore.dev>
References: <128826@nixpkgs.nixlore.dev> <128826.patch.8bc38e431c0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128826#discussion_r664089335
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sfm/default.nix b/pkgs/applications/misc/sfm/default.nix
> @@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
>      hash = "sha256-DwXKrSqcebNI5N9REXyMV16W2kr72IH9+sKSVehc5zw=";
>    };
>  
> -  configFile = lib.optionalString (conf!=null) (lib.writeText "config.def.h" conf);
> +  configFile = lib.optionalString (conf!=null) (builtins.toFile "config.def.h" conf);

```suggestion
  configFile = lib.optionalString (conf!=null) (writeText "config.def.h" conf);
```
and add it to inputs.
