From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-core: disable test failing on some darwin systems
Date: Fri, 18 Mar 2022 20:18:11 +0000
Message-ID: <164769.rc830324670@nixpkgs.nixlore.dev>
In-Reply-To: <164769.patch.8252adac2d11@nixpkgs.nixlore.dev>
References: <164769@nixpkgs.nixlore.dev> <164769.patch.8252adac2d11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164769#discussion_r830324670
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-core/default.nix b/pkgs/development/python-modules/azure-core/default.nix
> @@ -51,7 +51,25 @@ buildPythonPackage rec {
> [...]
> +    "test_patch_location_polling_fail"
> +    "test_patch_operation_location_polling_fail"
> +    "test_patch_operation_location_polling_fail"
> +    "test_put_location_polling_fail"
> +    "test_put_location_polling_fail"
> +    "test_put_operation_location_polling_fail"
> +    "test_put_operation_location_polling_fail"
> +  ];

This gets passed to pytest's `-k 'not ...`, so you just need a common substring for all of them
```suggestion
  ] ++ lib.optional stdenv.isDarwin [
    "location_polling_fail"
  ];
```
