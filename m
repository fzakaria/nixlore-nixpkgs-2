From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] SDL_compat: init at 1.2.52
Date: Fri, 13 May 2022 15:14:07 +0000
Message-ID: <172299.rc872507398@nixpkgs.nixlore.dev>
In-Reply-To: <172299.patch.2d2c3dfcac69@nixpkgs.nixlore.dev>
References: <172299@nixpkgs.nixlore.dev> <172299.patch.2d2c3dfcac69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172299#discussion_r872507398
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/SDL_compat/default.nix b/pkgs/development/libraries/SDL_compat/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  patches = [
> +    ./find-headers.patch
> +  ];
> +
> +  nativeBuildInputs = [ cmake pkg-config ];
> +
> +  propagatedBuildInputs = inputs;

```suggestion
  propagatedBuildInputs = [ SDL2 ]
    ++ optionals openglSupport [ libGL libGLU ]
  ;
```
