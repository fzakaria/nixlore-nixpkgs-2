From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flycast: fix vulkan
Date: Sun, 13 Nov 2022 00:35:33 +0000
Message-ID: <200243.rc1020822700@nixpkgs.nixlore.dev>
In-Reply-To: <200243.patch.ffb54f78f616@nixpkgs.nixlore.dev>
References: <200243@nixpkgs.nixlore.dev> <200243.patch.ffb54f78f616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200243#discussion_r1020822700
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/flycast/default.nix b/pkgs/applications/emulators/flycast/default.nix
> @@ -41,6 +44,10 @@ stdenv.mkDerivation rec {
>      miniupnpc
>    ];
>  
> +  postFixup = ''
> +    wrapProgram $out/bin/${pname} --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ vulkan-loader ]}

```suggestion
    wrapProgram $out/bin/flycast --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ vulkan-loader ]}
```
