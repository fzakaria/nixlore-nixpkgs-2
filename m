From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] febio: init at 3.5.1
Date: Tue, 01 Mar 2022 17:12:17 +0000
Message-ID: <161222.rc816976971@nixpkgs.nixlore.dev>
In-Reply-To: <161222.patch.e1edefa15766@nixpkgs.nixlore.dev>
References: <161222@nixpkgs.nixlore.dev> <161222.patch.e1edefa15766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161222#discussion_r816976971
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/febio/default.nix b/pkgs/development/libraries/febio/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  patches = [
> +    ./fix-cmake.patch  # cannot find mkl libraries without this
> +  ];
> +
> +  cmakeFlags = []
> +    ++ lib.optional mklSupport "-DUSE_MKL=On"
> +    ++ lib.optional mklSupport "-DMKLROOT=${mkl}"
> +  ;

```suggestion
  cmakeFlags = lib.optional mklSupport "-DUSE_MKL=On"
    ++ lib.optional mklSupport "-DMKLROOT=${mkl}";
```
