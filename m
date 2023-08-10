From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinocchio: 2.6.19 -> 2.6.20
Date: Thu, 10 Aug 2023 07:24:35 +0000
Message-ID: <248118.rc1289675783@nixpkgs.nixlore.dev>
In-Reply-To: <248118.patch.35360ba7fb38@nixpkgs.nixlore.dev>
References: <248118@nixpkgs.nixlore.dev> <248118.patch.35360ba7fb38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248118#discussion_r1289675783
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pinocchio/default.nix b/pkgs/development/libraries/pinocchio/default.nix
> @@ -38,20 +39,31 @@ stdenv.mkDerivation rec {
> [...]
> +    "-DBUILD_WITH_COLLISION_SUPPORT=ON"
> +  ] ++ lib.optionals (pythonSupport) [
> +    "-DBUILD_WITH_LIBPYTHON=ON"
> +  ] ++ lib.optionals (!pythonSupport) [
>      "-DBUILD_PYTHON_INTERFACE=OFF"
>    ];
>  
> +  doCheck = true;

```suggestion
  doCheck = !stdenv.isDarwin;
```
