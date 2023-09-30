From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlx42: init at 2.3.2
Date: Sat, 30 Sep 2023 22:26:15 +0000
Message-ID: <258259.rc1342015353@nixpkgs.nixlore.dev>
In-Reply-To: <258259.patch.f4b3660042e1@nixpkgs.nixlore.dev>
References: <258259@nixpkgs.nixlore.dev> <258259.patch.f4b3660042e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258259#discussion_r1342015353
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ml/mlx42/package.nix b/pkgs/by-name/ml/mlx42/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    rev = "refs/tags/v${finalAttrs.version}";
> +    hash = "sha256-JCBV8NWibSugqXkbgP0v3gDfaaMNFYztWpBRfHJUG8E=";
> +  };
> +
> +  postPatch = ''
> +    patchShebangs ./tools
> +    # Build shared library instead of static library
> +    substituteInPlace CMakeLists.txt \

```suggestion
    patchShebangs ./tools
  ''
  # Build shared library instead of static library
  + lib.optionalString enableShared ''
    substituteInPlace CMakeLists.txt \
```
