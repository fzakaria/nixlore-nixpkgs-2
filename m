From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/sgx: init
Date: Tue, 09 Nov 2021 21:47:21 +0000
Message-ID: <129432.rc746071741@nixpkgs.nixlore.dev>
In-Reply-To: <129432.patch.1da7b6b1284d@nixpkgs.nixlore.dev>
References: <129432@nixpkgs.nixlore.dev> <129432.patch.1da7b6b1284d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129432#discussion_r746071741
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/intel-sgx/default.nix b/pkgs/os-specific/linux/intel-sgx/default.nix
> @@ -0,0 +1,296 @@
> [...]
> +    texinfo
> +    bison
> +    flex
> +  ];
> +
> +  makeFlags = [ type ]
> +    # include the path to the SDK for PSW builds which depend on it
> +    ++ lib.optional (type == "psw") "SGX_SDK=${pkgs.intel-sgx-sdk}/usr/share/sgxsdk"

```suggestion
    ++ lib.optional (type == "psw") "SGX_SDK=${intel-sgx-sdk}/usr/share/sgxsdk"
```
