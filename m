From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/sgx: init
Date: Sat, 10 Jul 2021 08:04:49 +0000
Message-ID: <129432.rc667308030@nixpkgs.nixlore.dev>
In-Reply-To: <129432.patch.1da7b6b1284d@nixpkgs.nixlore.dev>
References: <129432@nixpkgs.nixlore.dev> <129432.patch.1da7b6b1284d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129432#discussion_r667308030
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/intel-sgx/default.nix b/pkgs/os-specific/linux/intel-sgx/default.nix
> @@ -0,0 +1,296 @@
> [...]
> +    substituteInPlace external/openmp/Makefile \
> +        --replace '$(RM) -rf openmp_code/final/build $(BUILD_DIR)/libsgx_omp.a' 'rm -f $(BUILD_DIR)/libsgx_omp.a' \
> +        --replace '$(RM) -rf openmp_code' 'echo >/dev/null' \
> +        --replace 'git clone' 'true || git clone'
> +
> +    substituteInPlace psw/ae/aesm_service/source/CMakeLists.txt \
> +        --replace '/usr/bin/getconf' '${getconf}/bin/getconf'
> +

nitpick to make editorconfig-checker happy:

```suggestion
```
