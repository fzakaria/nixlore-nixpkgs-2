From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: apply fix for detect_voidp_size
Date: Tue, 02 May 2023 22:31:21 +0000
Message-ID: <229528.rc1183106491@nixpkgs.nixlore.dev>
In-Reply-To: <229528.patch.5d6f02349bd0@nixpkgs.nixlore.dev>
References: <229528@nixpkgs.nixlore.dev> <229528.patch.5d6f02349bd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229528#discussion_r1183106491
X-GitHub-Login: lilyinstarlight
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

Do you think you could `fetchpatch` this instead of vendoring the patch file into the tree?

(should be able to use a URL like <https://github.com/mesonbuild/meson/commit/e12b5c1474701cac81cea75f1d8215ff3a11d9bf.patch>)

Also could you mention the upstream meson PR url in this comment?

Thank you for figuring this out!
