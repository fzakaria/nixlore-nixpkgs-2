From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocsolver: init at (WIP)
Date: Sun, 27 Nov 2022 20:32:37 +0000
Message-ID: <202705.rc1033005825@nixpkgs.nixlore.dev>
In-Reply-To: <202705.patch.70dec90b31b6@nixpkgs.nixlore.dev>
References: <202705@nixpkgs.nixlore.dev> <202705.patch.70dec90b31b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202705#discussion_r1033005825
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocsolver/default.nix b/pkgs/development/libraries/rocsolver/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +    "-DCMAKE_CXX_COMPILER=hipcc"
> +    # Manually define CMAKE_INSTALL_<DIR>
> +    # See: https://github.com/NixOS/nixpkgs/pull/197838
> +    "-DCMAKE_INSTALL_BINDIR=bin"
> +    "-DCMAKE_INSTALL_LIBDIR=lib"
> +    "-DCMAKE_INSTALL_INCLUDEDIR=include"
> +  ] ++ lib.optionals (gpuTargets != null) [
> +    "-DGPU_TARGETS=${lib.strings.concatStringsSep ";" gpuTargets}"

```suggestion
    "-DGPU_TARGETS=${lib.concatStringsSep ";" gpuTargets}"
```
