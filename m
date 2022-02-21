From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanodbc: init at 2.13.0
Date: Mon, 21 Feb 2022 22:52:19 +0000
Message-ID: <161196.rc811466343@nixpkgs.nixlore.dev>
In-Reply-To: <161196.rc811374169@nixpkgs.nixlore.dev>
References: <161196@nixpkgs.nixlore.dev> <161196.rc811374169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161196#discussion_r811466343
X-GitHub-Login: SuperSandro2000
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

```suggestion
  cmakeFlags = if (stdenv.hostPlatform.isStatic) then
    [ "-DBUILD_STATIC_LIBS=ON" ]
  else
   [ "-DBUILD_SHARED_LIBS=ON" ];
```
