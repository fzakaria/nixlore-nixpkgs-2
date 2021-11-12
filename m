From: "kevinmehall" <kevinmehall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PyTorch: Reduce closure size by ~500MB
Date: Fri, 12 Nov 2021 21:00:25 +0000
Message-ID: <144814.rc748582753@nixpkgs.nixlore.dev>
In-Reply-To: <144814.rc747521472@nixpkgs.nixlore.dev>
References: <144814@nixpkgs.nixlore.dev> <144814.rc747521472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144814#discussion_r748582753
X-GitHub-Login: kevinmehall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -257,6 +257,8 @@ in buildPythonPackage rec {
>      ])
>    ];
>    postInstall = ''
> +    find "$out/${python.sitePackages}/torch/include" "$out/${python.sitePackages}/torch/lib" -type f -exec remove-references-to -t ${stdenv.cc} '{}' +

This is to avoid pulling in the `gcc` compiler executable.

`libgcc_s` isn't affected:
```
$ ldd /nix/store/2zxcx4d2xdyxldhlkv827kxh3fibj9w1-python3.9-pytorch-1.9.0/lib/python3.9/site-packages/torch/lib/libtorch.so  | grep libgcc
	libgcc_s.so.1 => /nix/store/2zchy9mdx3kk166i98cx5sriq2c1bdsn-glibc-2.33-55/lib/libgcc_s.so.1 (0x00007f61403c6000)
```
