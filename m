From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torchvision: fix #217878; migrate to cudaPackages
Date: Sun, 26 Feb 2023 18:23:30 +0000
Message-ID: <218035.rc1118130402@nixpkgs.nixlore.dev>
In-Reply-To: <218035.patch.ed00c38e0a48@nixpkgs.nixlore.dev>
References: <218035@nixpkgs.nixlore.dev> <218035.patch.ed00c38e0a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218035#discussion_r1118130402
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchvision/default.nix b/pkgs/development/python-modules/torchvision/default.nix
> @@ -34,17 +45,18 @@ in buildPythonPackage rec {
> [...]
> -    ++ lib.optionals cudaSupport [ cudnn ];
> +  buildInputs = [ libjpeg_turbo libpng ];
>  
>    propagatedBuildInputs = [ numpy pillow torch scipy ];
>  
> -  preBuild = lib.optionalString cudaSupport ''
> +  preConfigure = lib.optionalString cudaSupport ''
> +    export CC=${cudatoolkit.cc}/bin/cc

Actually, can we also leave a comment here, for further reference? That we're basically ignoring the toolchain that comes from `stdenv` until we've figured out a better way to substitute one
