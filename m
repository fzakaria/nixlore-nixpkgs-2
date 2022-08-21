From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Sun, 21 Aug 2022 01:30:33 +0000
Message-ID: <187032.rc950769436@nixpkgs.nixlore.dev>
In-Reply-To: <187032.patch.d51a388543d5@nixpkgs.nixlore.dev>
References: <187032@nixpkgs.nixlore.dev> <187032.patch.d51a388543d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187032#discussion_r950769436
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markdown-it-py/default.nix b/pkgs/development/python-modules/markdown-it-py/default.nix
> @@ -27,19 +28,31 @@ buildPythonPackage rec {
> [...]
> +    # This only affects projects that depend on 'markdown-it-py[linkify]'
> +    (fetchpatch {
> +      # https://github.com/executablebooks/markdown-it-py/pull/218
> +      url = "https://github.com/executablebooks/markdown-it-py/commit/96931bbc2afa4aafb321e24e64af20ec14a7187f.patch";
> +      name = "hukkin-allow-linkify-v2.patch";
> +      sha256 = "SqOtM0PXd8ZtSurqCqNEbJd9XoEAKl8B4D7kSC3Fq/Q=";
> +    })
>    ];

Please use substituteInPlace to prevent apply errors in the future.
