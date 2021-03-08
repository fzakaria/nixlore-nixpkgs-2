From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide (darwin): fix or enable darwin build for many packages (3)
Date: Mon, 08 Mar 2021 18:17:20 +0000
Message-ID: <115424.rc589643700@nixpkgs.nixlore.dev>
In-Reply-To: <115424.patch.06f3076639a8@nixpkgs.nixlore.dev>
References: <115424@nixpkgs.nixlore.dev> <115424.patch.06f3076639a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115424#discussion_r589643700
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cminpack/default.nix b/pkgs/development/libraries/cminpack/default.nix
> @@ -8,8 +8,12 @@ stdenv.mkDerivation rec {
>      sha256 = "17yh695aim508x1kn9zf6g13jxwk3pi3404h5ix4g5lc60hzs1rw";
>    };
>  
> -  patchPhase = ''
> -    sed -i s,/usr/local,$out, Makefile
> +  postPatch = ''
> +    substituteInPlace Makefile \
> +      --replace '/usr/local' '$(out)' \

```suggestion
      --replace '/usr/local' '${placeholder "out"}' \
```
