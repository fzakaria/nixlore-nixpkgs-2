From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerfile-language-server-nodejs: fix build
Date: Fri, 15 Sep 2023 16:01:50 +0000
Message-ID: <255259.rc1327505878@nixpkgs.nixlore.dev>
In-Reply-To: <255259.patch.206cae879f0c@nixpkgs.nixlore.dev>
References: <255259@nixpkgs.nixlore.dev> <255259.patch.206cae879f0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255259#discussion_r1327505878
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/dockerfile-language-server-nodejs/default.nix b/pkgs/development/tools/language-servers/dockerfile-language-server-nodejs/default.nix
> @@ -14,6 +14,13 @@ buildNpmPackage rec {
> [...]
>    };
>  
> +  # patch build script to also run `tsc -p ./src`
> +  postPatch = ''
> +      substituteInPlace "./package.json" --replace \
> +        "tsc -p ." \
> +        "tsc -p ./src && tsc -p ."
> +    '';

```suggestion
  preBuild = ''
    npm run prepublishOnly
  '';
```
