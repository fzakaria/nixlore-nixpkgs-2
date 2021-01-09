From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clpm: init at 0.3.5
Date: Sat, 09 Jan 2021 16:31:27 +0000
Message-ID: <108849.rc554445261@nixpkgs.nixlore.dev>
In-Reply-To: <108849.patch.319e39c61a66@nixpkgs.nixlore.dev>
References: <108849@nixpkgs.nixlore.dev> <108849.patch.319e39c61a66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108849#discussion_r554445261
X-GitHub-Login: SuperSandro2000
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

```suggestion
  buildPhase = ''
    # Libs are copied working directory to avoid error when build script tries to deploy them
    ln -s $openssl/lib/libcrypto.so.* .
    ln -s $openssl/lib/libssl.so.* .
```

I think that should work.
