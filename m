From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron_19: init at 19.0.7
Date: Thu, 07 Jul 2022 12:52:30 +0000
Message-ID: <180269.rc915836873@nixpkgs.nixlore.dev>
In-Reply-To: <180269.patch.715b7691f2c4@nixpkgs.nixlore.dev>
References: <180269@nixpkgs.nixlore.dev> <180269.patch.715b7691f2c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180269#discussion_r915836873
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/generic.nix b/pkgs/development/tools/electron/generic.nix
> @@ -39,21 +40,23 @@ let
> [...]
> +     aarch64-darwin = "darwin-arm64";
> +  } // lib.optionalAttrs (lib.versionOlder version "19.0.0") {
> +    i686-linux = "linux-ia32";
>    };
>  
>    get = as: platform: as.${platform.system} or
> -    "Unsupported system: ${platform.system}";
> +    throw "Unsupported system: ${platform.system}";

we might miss here some ()

```
error: attempt to call something which is not a function but a string

       at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-0/pkgs/development/tools/electron/generic.nix:58:23:

           57|
           58|   get = as: platform: as.${platform.system} or
             |                       ^
           59|     throw "Unsupported system: ${platform.system}";

       … while evaluating 'get'
```
