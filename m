From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aesmd: allow to customize quote provider library, init sgx-azure-dcap-client at 1.11.2
Date: Sat, 03 Dec 2022 04:40:11 +0000
Message-ID: <203449.rc1038704959@nixpkgs.nixlore.dev>
In-Reply-To: <203449.patch.4e937f0d6b8f@nixpkgs.nixlore.dev>
References: <203449@nixpkgs.nixlore.dev> <203449.patch.4e937f0d6b8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203449#discussion_r1038704959
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx/azure-dcap-client/test-suite.nix b/pkgs/os-specific/linux/sgx/azure-dcap-client/test-suite.nix
> @@ -0,0 +1,34 @@
> [...]
> +  ];
> +
> +  # No need to build `sgx-azure-dcap-client` again
> +  postPatch = ''
> +    substituteInPlace ./src/Linux/Makefile.in \
> +      --replace '$(TEST_SUITE): $(PROVIDER_LIB) $(TEST_SUITE_OBJ)' \
> +                '$(TEST_SUITE): $(TEST_SUITE_OBJ)'
> +  '';

I think we should do all patching in the default.nix if possible
