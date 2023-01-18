From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] rocm-related: implement more derivations
Date: Wed, 18 Jan 2023 12:59:25 +0000
Message-ID: <206995.rc1073502254@nixpkgs.nixlore.dev>
In-Reply-To: <206995.rc1071199480@nixpkgs.nixlore.dev>
References: <206995@nixpkgs.nixlore.dev> <206995.rc1071199480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206995#discussion_r1073502254
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hipfft/default.nix b/pkgs/development/libraries/hipfft/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +  cmakeFlags = [
> +    "-DCMAKE_C_COMPILER=hipcc"
> +    "-DCMAKE_CXX_COMPILER=hipcc"
> +    "-DCMAKE_MODULE_PATH=${hip}/lib/cmake/hip"
> +    "-DHIP_ROOT_DIR=${hip}"
> +    "-DHIP_PATH=${hip}"
> +    # Manually define CMAKE_INSTALL_<DIR>
> +    # See: https://github.com/NixOS/nixpkgs/pull/197838

I think anyone who is curious enough to open that link can scroll down a bit honestly.
It's not worth a superfluous commit that will change sooner or later when this is fixed upstream.
