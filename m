From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leocad: 21.03 -> 21.06 + library update + povray functionality
Date: Mon, 30 May 2022 21:37:07 +0000
Message-ID: <140814.rc885085961@nixpkgs.nixlore.dev>
In-Reply-To: <140814.patch.1910aeba407b@nixpkgs.nixlore.dev>
References: <140814@nixpkgs.nixlore.dev> <140814.patch.1910aeba407b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140814#discussion_r885085961
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/leocad/default.nix b/pkgs/applications/graphics/leocad/default.nix
> @@ -14,26 +16,33 @@ set the variable LEOCAD_LIB=/path/to/libs/ or use option -l /path/to/libs/
> [...]
>    buildInputs = [ zlib ];
>  
> +  propagatedBuildInputs = [ povray ];
> +
> +  patches = (substituteAll {
> +    src = ./povray.patch;
> +    inherit povray;
> +  });

```suggestion
  patches = [
    (substituteAll {
      src = ./povray.patch;
      inherit povray;
    })
  ];
```
