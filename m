From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] criterion: 2.3.3 -> 2.4.1
Date: Mon, 15 Aug 2022 12:51:14 +0000
Message-ID: <181821.rc945691514@nixpkgs.nixlore.dev>
In-Reply-To: <181821.rc943732532@nixpkgs.nixlore.dev>
References: <181821@nixpkgs.nixlore.dev> <181821.rc943732532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181821#discussion_r945691514
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/criterion/default.nix b/pkgs/development/libraries/criterion/default.nix
> @@ -1,33 +1,41 @@
> [...]
>  
>    cmakeFlags = [ "-DCTESTS=ON" ];
>    doCheck = true;
> -  checkTarget = "criterion_tests test";
> +  checkTarget = "test";
> +
> +  preConfigure = ''
> +    patchShebangs ci/isdir.py src/protocol/gen-pb.py

Removing it leads the configure script to fail with `ERROR: Could not execute command "/build/source/ci/isdir.py .git"`, even with `--pure`

I used `nix-build --pure /path/to/work/nixpkgs -A criterion` by the way
