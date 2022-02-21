From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanodbc: init at 2.13.0
Date: Mon, 21 Feb 2022 19:00:43 +0000
Message-ID: <161196.rc811374169@nixpkgs.nixlore.dev>
In-Reply-To: <161196.patch.7543524f9cae@nixpkgs.nixlore.dev>
References: <161196@nixpkgs.nixlore.dev> <161196.patch.7543524f9cae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161196#discussion_r811374169
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nanodbc/default.nix b/pkgs/development/libraries/nanodbc/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = [ unixODBC ];
> +
> +  cmakeFlags = [
> +    "-DBUILD_SHARED_LIBS=ON"
> +    "-DBUILD_STATIC_LIBS=ON"
> +  ];

We'd want to build the shared lib only by default.
And the static lib when requested.

```suggestion
  cmakeFlags = 
    lib.optionals (!stdenv.hostPlatform.isStatic) [ "-DBUILD_SHARED_LIBS=ON" ]
    ++ lib.optionals (stdenv.hostPlatform.isStatic) [ "-DBUILD_STATIC_LIBS=ON" ];
```
