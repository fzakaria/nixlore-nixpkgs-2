From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroad: apply patch to fix build with gcc 11 and glibc 2.35
Date: Fri, 05 Aug 2022 11:57:48 +0000
Message-ID: <185239.rc938741360@nixpkgs.nixlore.dev>
In-Reply-To: <185239.patch.70c49766aff9@nixpkgs.nixlore.dev>
References: <185239@nixpkgs.nixlore.dev> <185239.patch.70c49766aff9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185239#discussion_r938741360
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/0ad/game.nix b/pkgs/games/0ad/game.nix
> @@ -50,7 +50,13 @@ stdenv.mkDerivation rec {
>      "-I${fmt.dev}/include"
>    ];
>  
> -  patches = [ ./rootdir_env.patch ];
> +  patches = [
> +    ./rootdir_env.patch
> +    (fetchpatch {
> +      url = "https://github.com/0ad/0ad/commit/7df614338cbd41f5e254ce75f649490b2637e1d0.patch";

```suggestion
      # fix build with gcc11 and glibc 2.35
      url = "https://github.com/0ad/0ad/commit/7df614338cbd41f5e254ce75f649490b2637e1d0.patch";
```

A comment here goes a long way, because what the patch does is not immediately obvious.
