From: "eli-schwartz" <eli-schwartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meson: 0.64.1 -> 1.0.0
Date: Sun, 22 Jan 2023 02:06:35 +0000
Message-ID: <211864.rc1083379687@nixpkgs.nixlore.dev>
In-Reply-To: <211864.patch.022c01aa39f1@nixpkgs.nixlore.dev>
References: <211864@nixpkgs.nixlore.dev> <211864.patch.022c01aa39f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211864#discussion_r1083379687
X-GitHub-Login: eli-schwartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
> @@ -65,13 +67,23 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +    # requires git, creating cyclic dependency
> +    rm -r "test cases/common/66 vcstag"
> +    # requires glib, creating cyclic dependency
> +    rm -r "test cases/linuxlike/6 subdir include order"
> +    rm -r "test cases/linuxlike/9 compiler checks with dependencies"
> +    # requires cmake, creating cyclic dependency
> +    substituteInPlace "test cases/failing/111 empty fallback/test.json" \
> +      --replace "tried pkgconfig and cmake" "tried pkgconfig"

Fixed upstream, thanks for the bug report.

**Edit(jtojnar):** https://github.com/mesonbuild/meson/pull/11321
