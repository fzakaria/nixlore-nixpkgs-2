From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uxn: 2021-08-30 -> 2022-10-22
Date: Tue, 25 Oct 2022 15:49:20 +0000
Message-ID: <197709.rc1004666009@nixpkgs.nixlore.dev>
In-Reply-To: <197709.patch.f39675f444e7@nixpkgs.nixlore.dev>
References: <197709@nixpkgs.nixlore.dev> <197709.patch.f39675f444e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197709#discussion_r1004666009
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/uxn/default.nix b/pkgs/applications/emulators/uxn/default.nix
> @@ -4,42 +4,44 @@
> [...]
> -    hash = "sha256-/hxDYi814nQydm2iQk4NID4vpJ3BcBcM6NdL0iuZk5M=";
> +    repo = "uxn";
> +    rev = "1b2049e238df96f32335edf1c6db35bd09f8b42d";
> +    hash = "sha256-lwms+qUelfpTC+i2m5b3dW7ww9298YMPFdPVsFrwcDQ=";
>    };
>  
> +  postPatch = ''
> +    sed -e 's|-L/usr/local/lib ||' build.sh

need `-i` or else there's no mutation
```suggestion
    sed -i -e 's|-L/usr/local/lib ||' build.sh
```
