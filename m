From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: Update runtime dependencies
Date: Mon, 11 Oct 2021 19:20:19 +0000
Message-ID: <140270.rc726516251@nixpkgs.nixlore.dev>
In-Reply-To: <140270.patch.ca714eb1d656@nixpkgs.nixlore.dev>
References: <140270@nixpkgs.nixlore.dev> <140270.patch.ca714eb1d656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140270#discussion_r726516251
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
> @@ -13,8 +15,10 @@ stdenvNoCC.mkDerivation rec {
>      sha256 = "00xr74yc0kj9rrqa1a8b7bih865qlp9i4zs67ysavkfrjrwwssxm";
>    };
>  
> -  nativeBuildInputs = [ bison curl git perl ];
> +  nativeBuildInputs = [ bison curl perl ];
>    buildInputs = [ flex gnat11 zlib ];
> +  propagatedBuildInputs = [ ] ++ lib.optionals installExtraPackages [
> +                          git ncurses pkg-config python3Minimal ];

```suggestion
  propagatedBuildInputs = lib.optionals installExtraPackages [
    git
    ncurses
    pkg-config
    python3Minimal
  ];
```
