From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asmjit: init at unstable-2022-11-10
Date: Thu, 17 Nov 2022 23:25:44 +0000
Message-ID: <201613.rc1025835823@nixpkgs.nixlore.dev>
In-Reply-To: <201613.patch.bb4677b80c5c@nixpkgs.nixlore.dev>
References: <201613@nixpkgs.nixlore.dev> <201613.patch.bb4677b80c5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201613#discussion_r1025835823
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/asmjit/default.nix b/pkgs/development/libraries/asmjit/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    owner = "asmjit";
> +    repo = "asmjit";
> +    rev = "0c03ed2f7497441ac0de232bda2e6b8cc041b2dc";
> +    hash = "sha256-CfTtdgb+ZCLHwCRa+t2O4CG9rhHgqPLcfHDqLBvI9Tg=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake

Since we already use CMake I suggest adding Ninja support here as well. This will speed up the builds because it uses `NIX_BUILD_CORES` by default and does not depend on the `enableParallelBuilding` flag.
```suggestion
    cmake
    ninja
```
