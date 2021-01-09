From: "storvik" <storvik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clpm: init at 0.3.5
Date: Sat, 09 Jan 2021 17:13:24 +0000
Message-ID: <108849.rc554449539@nixpkgs.nixlore.dev>
In-Reply-To: <108849.rc554445261@nixpkgs.nixlore.dev>
References: <108849@nixpkgs.nixlore.dev> <108849.rc554445261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108849#discussion_r554449539
X-GitHub-Login: storvik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/clpm/default.nix b/pkgs/development/tools/clpm/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  ];
> +
> +  libssl = openssl.out;
> +
> +  buildPhase = ''
> +    # Libs are copied working directory to avoid error when build script tries to deploy them
> +    cp $libssl/lib/libcrypto.so.* .
> +    cp $libssl/lib/libssl.so.* .

I can confirm that it's working with symlink too. However I still have to set `libssl = openssl.out` as `$openssl` points to `openssl-1.1.1i-bin/` and libraries are present in `openssl-1.1.1i/`. Openssl is a "multi output package" it seems. Is it ok to replace `cp` with `ln` but keep `libssl`?
