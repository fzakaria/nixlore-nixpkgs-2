From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PyTorch: Reduce closure size by ~500MB
Date: Thu, 11 Nov 2021 13:58:29 +0000
Message-ID: <144814.rc747521472@nixpkgs.nixlore.dev>
In-Reply-To: <144814.patch.504579519771@nixpkgs.nixlore.dev>
References: <144814@nixpkgs.nixlore.dev> <144814.patch.504579519771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144814#discussion_r747521472
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -257,6 +257,8 @@ in buildPythonPackage rec {
>      ])
>    ];
>    postInstall = ''
> +    find "$out/${python.sitePackages}/torch/include" "$out/${python.sitePackages}/torch/lib" -type f -exec remove-references-to -t ${stdenv.cc} '{}' +

I have to check when I have access to a Nix machine (home), but doesn't Torch require `libgcc_s` (probably for unwinding/exception handling)?
