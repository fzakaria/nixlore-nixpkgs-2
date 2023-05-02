From: "eli-schwartz" <eli-schwartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: apply fix for detect_voidp_size
Date: Tue, 02 May 2023 23:24:52 +0000
Message-ID: <229528.rc1183131266@nixpkgs.nixlore.dev>
In-Reply-To: <229528.rc1183106491@nixpkgs.nixlore.dev>
References: <229528@nixpkgs.nixlore.dev> <229528.rc1183106491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229528#discussion_r1183131266
X-GitHub-Login: eli-schwartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
> @@ -72,6 +72,9 @@ python3.pkgs.buildPythonApplication rec {
>          "docs/yaml/objects/dep.yaml"
>        ];
>      })
> +
> +    # Fix detection of CMAKE_SIZEOF_VOID_P
> +    ./CMAKE_SIZEOF_VOID_P.patch

The PR is now merged upstream, so you do not need to use a `pull/11761/commits/` style link for fetchpatch anymore. The new commit sha1 is [7c78c2b5a0314078bdabb998ead56925dc8b0fc0](https://github.com/mesonbuild/meson/commit/7c78c2b5a0314078bdabb998ead56925dc8b0fc0).

Thanks for reporting. :)
