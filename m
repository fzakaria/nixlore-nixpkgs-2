From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pam-reattach: cleanup
Date: Sat, 10 Dec 2022 17:43:47 +0000
Message-ID: <205509.rc1045114656@nixpkgs.nixlore.dev>
In-Reply-To: <205509.patch.ecb90bec9a7a@nixpkgs.nixlore.dev>
References: <205509@nixpkgs.nixlore.dev> <205509.patch.ecb90bec9a7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205509#discussion_r1045114656
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/pam-reattach/default.nix b/pkgs/os-specific/darwin/pam-reattach/default.nix
> @@ -26,12 +19,10 @@ stdenv.mkDerivation rec {
> [...]
> -  ]
> -  ++ lib.optional (sdk != null)
> -    "-DCMAKE_LIBRARY_PATH=${sdk}/usr/lib";
> +  ] ++ lib.optional stdenv.isAarch64 "-DCMAKE_LIBRARY_PATH=${darwin.apple_sdk.sdk}/usr/lib";
>  
>    buildInputs = [ openpam ]
> -    ++ lib.optional (sdk != null) sdk;
> +    ++ lib.optional stdenv.isAarch64 darwin.apple_sdk.sdk;

```suggestion
    ++ lib.optional (!stdenv.isAarch64) darwin.apple_sdk.sdk;
```
