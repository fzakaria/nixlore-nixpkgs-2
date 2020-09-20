From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_hop:_2.5.1_=E2=86=92_3.3.0?=
Date: Sun, 20 Sep 2020 16:01:32 +0000
Message-ID: <97887.rc491705372@nixpkgs.nixlore.dev>
In-Reply-To: <97887.patch.fbd0b7ace4d9@nixpkgs.nixlore.dev>
References: <97887@nixpkgs.nixlore.dev> <97887.patch.fbd0b7ace4d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97887#discussion_r491705372
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bigloo/default.nix b/pkgs/development/compilers/bigloo/default.nix
> @@ -1,17 +1,28 @@
> [...]
> +  ;
> +
>    propagatedBuildInputs = [ gmp ];
>  
>    preConfigure =
> +    # For libuv on darwin
> +    '' export LIBTOOLIZE=libtoolize
> +    '' +

```suggestion
  preConfigure = stdenv.lib.optionalString stdenv.isDarwn ''
    export LIBTOOLIZE=libtoolize
  '' +
```
if it's only needed for darwin, but I don't think it would be harmful to have this expose to either platform
