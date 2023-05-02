From: "MaxHearnden" <MaxHearnden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: apply fix for detect_voidp_size
Date: Tue, 02 May 2023 22:55:20 +0000
Message-ID: <229528.rc1183118071@nixpkgs.nixlore.dev>
In-Reply-To: <229528.rc1183106491@nixpkgs.nixlore.dev>
References: <229528@nixpkgs.nixlore.dev> <229528.rc1183106491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229528#discussion_r1183118071
X-GitHub-Login: MaxHearnden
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

Thanks for the feedback, I have changed it to using fetchpatch instead
