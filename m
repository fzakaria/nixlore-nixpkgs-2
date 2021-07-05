From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] osl: 1.10.9 -> 1.11.14.2
Date: Mon, 05 Jul 2021 18:31:54 +0000
Message-ID: <129248.rc664083944@nixpkgs.nixlore.dev>
In-Reply-To: <129248.patch.a2c2da2ff00d@nixpkgs.nixlore.dev>
References: <129248@nixpkgs.nixlore.dev> <129248.patch.a2c2da2ff00d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129248#discussion_r664083944
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/appleseed/default.nix b/pkgs/tools/graphics/appleseed/default.nix
> @@ -1,52 +1,47 @@
> [...]
> -      "-DUSE_SSE=ON"
> -      "-DUSE_SSE42=ON"
> -  ];
> +    "-DINSTALL_TESTS=OFF"
> +    "-DWITH_BENCH=OFF" # installation fails
> +    "-DUSE_STATIC_BOOST=OFF"
> +  ] ++ lib.optionals stdenv.hostPlatform.isx86_64 ([ "-DUSE_SSE=ON" ] ++
> +      lib.optional stdenv.hostPlatform.sse4_2Support "-DUSE_SSE42=ON");

```suggestion
  ] ++ lib.optionals stdenv.hostPlatform.isx86_64 [ "-DUSE_SSE=ON" ]
  ++ lib.optional stdenv.hostPlatform.sse4_2Support "-DUSE_SSE42=ON";
```
