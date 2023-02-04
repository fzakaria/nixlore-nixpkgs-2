From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] miriway: init at unstable-2022-12-18
Date: Sat, 04 Feb 2023 01:19:25 +0000
Message-ID: <212199.rc1096437884@nixpkgs.nixlore.dev>
In-Reply-To: <212199.rc1096413514@nixpkgs.nixlore.dev>
References: <212199@nixpkgs.nixlore.dev> <212199.rc1096413514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212199#discussion_r1096437884
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/miriway/default.nix b/pkgs/applications/window-managers/miriway/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    hash = "sha256-H+IZgI1IQxNl5yAygbDKXkyXajGHV/mp9gEqZcp0TeE=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace "\''${CMAKE_INSTALL_PREFIX}/bin" "\''${CMAKE_INSTALL_BINDIR}" \
> +      --replace "/usr/share" "\''${CMAKE_INSTALL_DATADIR}" \
> +      --replace "/etc" "\''${CMAKE_INSTALL_SYSCONFDIR}"

I disagree, the `FULL` variants don't offer a single benefit here.

This replaces paths that are used in `install` invocations. `install` is fully `CMAKE_INSTALL_PREFIX`-aware, so there is nothing to be gained from using the `FULL` variables. See [clang](https://github.com/llvm/llvm-project/blob/e8231eaa154396c5ff3c29314cdca8f2e0118200/clang/CMakeLists.txt#L360-L376) as a notably large CMake user where this works perfectly fine for us (except where we have to [*add* `CMAKE_INSTALL_<dir>` usages that upstream missed with a patch](https://github.com/NixOS/nixpkgs/blob/a100acd7bbf105915b0004427802286c37738fef/pkgs/development/compilers/llvm/8/clang/gnu-install-dirs.patch)), and [CMake's `install` docs](https://cmake.org/cmake/help/latest/command/install.html#installing-files) using regular `CMAKE_INSTALL_<dir>` in their examples.

Explicitly using the `FULL` variants really only matters for i.e. pkg-config file generations where a full path is expected, which this package doesn't do.
