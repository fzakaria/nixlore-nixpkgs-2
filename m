From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iodine: unstable-2019-09-27 -> 0.8.0
Date: Fri, 09 Jun 2023 19:34:42 +0000
Message-ID: <227781.rc1224690642@nixpkgs.nixlore.dev>
In-Reply-To: <227781.patch.40b7b915a7bb@nixpkgs.nixlore.dev>
References: <227781@nixpkgs.nixlore.dev> <227781.patch.40b7b915a7bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227781#discussion_r1224690642
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/iodine/default.nix b/pkgs/tools/networking/iodine/default.nix
> @@ -2,20 +2,20 @@
> [...]
>    };
>  
>    buildInputs = [ zlib ];
>  
>    patchPhase = ''sed -i "s,/sbin/route,${nettools}/bin/route," src/tun.c'';
>  
> -  env.NIX_CFLAGS_COMPILE = "-DIFCONFIGPATH=\"${nettools}/bin/\"";
> +  env.NIX_CFLAGS_COMPILE = "-DIFCONFIGPATH=\"${nettools}/bin/\" -DROUTEPATH=\"${nettools}/bin/\"";

```suggestion
  env.NIX_CFLAGS_COMPILE = ''-DIFCONFIGPATH="${nettools}/bin/" -DROUTEPATH="${nettools}/bin/"'';
```
nit
