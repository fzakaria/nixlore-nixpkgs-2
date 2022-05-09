From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] srb2,srb2kart: init
Date: Mon, 09 May 2022 20:16:49 +0000
Message-ID: <170295.rc868411749@nixpkgs.nixlore.dev>
In-Reply-To: <170295.patch.9b2060f517b0@nixpkgs.nixlore.dev>
References: <170295@nixpkgs.nixlore.dev> <170295.patch.9b2060f517b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170295#discussion_r868411749
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/srb2kart/default.nix b/pkgs/games/srb2kart/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +    libpng
> +    curl
> +  ];
> +
> +  cmakeFlags = [
> +    "-DSRB2_ASSET_DIRECTORY=${assets}"
> +    # Some includes are not detected automatically for some reason.
> +    "-DSDL2_INCLUDE_DIR=${SDL2}/include"

```suggestion
    "-DSDL2_INCLUDE_DIR=${SDL2}/include/SDL2"
```
The above error would expect this but it might not work with SDL2 itself.
