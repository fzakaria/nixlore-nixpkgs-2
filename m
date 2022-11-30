From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aesmd: allow to customize quote provider library, init sgx-azure-dcap-client at 1.11.2
Date: Wed, 30 Nov 2022 08:37:21 +0000
Message-ID: <203449.rc1035672959@nixpkgs.nixlore.dev>
In-Reply-To: <203449.rc1035669112@nixpkgs.nixlore.dev>
References: <203449@nixpkgs.nixlore.dev> <203449.rc1035669112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203449#discussion_r1035672959
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx/azure-dcap-client/default.nix b/pkgs/os-specific/linux/sgx/azure-dcap-client/default.nix
> @@ -79,6 +80,10 @@ stdenv.mkDerivation rec {
>      "DESTDIR=$(out)"
>    ];
>  
> +  # Online test suite; run with
> +  # $(nix-build -A sgx-azure-dcap-client.tests.suite)/bin/tests
> +  passthru.tests.suite = callPackage ./test-suite.nix { };

We have something similar for the SGX hardware tests: 

https://github.com/NixOS/nixpkgs/blob/e76c78d20685a043d23f5f9e0ccd2203997f1fb1/pkgs/os-specific/linux/sgx/sdk/default.nix#L260-L276

I think it makes sense to have the test suite available to easily test upgrades.
