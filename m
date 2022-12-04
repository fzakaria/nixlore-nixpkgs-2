From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aesmd: allow to customize quote provider library, init sgx-azure-dcap-client at 1.11.2
Date: Sun, 04 Dec 2022 19:09:45 +0000
Message-ID: <203449.rc1039016665@nixpkgs.nixlore.dev>
In-Reply-To: <203449.rc1038950188@nixpkgs.nixlore.dev>
References: <203449@nixpkgs.nixlore.dev> <203449.rc1038950188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203449#discussion_r1039016665
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx/azure-dcap-client/default.nix b/pkgs/os-specific/linux/sgx/azure-dcap-client/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +      --replace '##CURLINC##' '${curl.dev}/include/curl/' \
> +      --replace '-Wall' '-Wall -Wno-deprecated-declarations' \
> +      --replace 'prefix = /usr/local' 'prefix =' \
> +      --replace '$(TEST_SUITE): $(PROVIDER_LIB) $(TEST_SUITE_OBJ)' '$(TEST_SUITE): $(TEST_SUITE_OBJ)'
> +  '';
> +
> +  makeFlags = [
> +    "-C src/Linux"

Missed the forest for the trees, I guess. This makes a lot of sense, thanks.
