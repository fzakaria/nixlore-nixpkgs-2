From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aesmd: allow to customize quote provider library, init sgx-azure-dcap-client at 1.11.2
Date: Sun, 04 Dec 2022 19:08:44 +0000
Message-ID: <203449.rc1039016523@nixpkgs.nixlore.dev>
In-Reply-To: <203449.rc1038950636@nixpkgs.nixlore.dev>
References: <203449@nixpkgs.nixlore.dev> <203449.rc1038950636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203449#discussion_r1039016523
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx/azure-dcap-client/default.nix b/pkgs/os-specific/linux/sgx/azure-dcap-client/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +    mkdir -p src/Linux/ext/intel
> +    find -L '${headers}' -type f -exec ln -s {} src/Linux/ext/intel \;
> +
> +    substitute src/Linux/Makefile{.in,} \
> +      --replace '##CURLINC##' '${curl.dev}/include/curl/' \
> +      --replace '-Wall' '-Wall -Wno-deprecated-declarations' \
> +      --replace 'prefix = /usr/local' 'prefix =' \
> +      --replace '$(TEST_SUITE): $(PROVIDER_LIB) $(TEST_SUITE_OBJ)' '$(TEST_SUITE): $(TEST_SUITE_OBJ)'

This just makes sure that the provider lib is not built again when building the test suite. Also see https://github.com/NixOS/nixpkgs/pull/203449#discussion_r1038704959
