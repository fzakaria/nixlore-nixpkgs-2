From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chickenPackages: various fixes
Date: Wed, 12 Apr 2023 21:04:53 +0000
Message-ID: <225860.rc1164653082@nixpkgs.nixlore.dev>
In-Reply-To: <225860.patch.2120f22bafa0@nixpkgs.nixlore.dev>
References: <225860@nixpkgs.nixlore.dev> <225860.patch.2120f22bafa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225860#discussion_r1164653082
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
> @@ -84,6 +80,38 @@ in {
> [...]
> +      old)
> +    // {
> +      postPatch = ''
> +        substituteInPlace opengl.egg \
> +          --replace '"-framework OpenGL"' '"-framework" "OpenGL"' \
> +          --replace '"-framework Foundation"' '"-framework" "Foundation"'
> +      '';
> +    };

You can do it in one go
```nix
    {
       postPatch = old.postPatch or "" + ''
         substituteInPlace opengl.egg --replace 'framework ' 'framework" "'
         '';
     }
     // (addToBuildInputsWithPkgConfig ([ pkgs.libGL pkgs.libGLU ]
     ++ lib.optionals stdenv.isDarwin (with pkgs.darwin.apple_sdk.frameworks; [ OpenGL Foundation ])) old);
```

https://github.com/Et7f3/nixpkgs/commit/cd258d3bb8741ebcd243b4d26c8accd4962ada98
