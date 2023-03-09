From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torchvision: fix #217878; migrate to cudaPackages
Date: Thu, 09 Mar 2023 15:38:05 +0000
Message-ID: <218035.rc1131217000@nixpkgs.nixlore.dev>
In-Reply-To: <218035.rc1118130402@nixpkgs.nixlore.dev>
References: <218035@nixpkgs.nixlore.dev> <218035.rc1118130402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218035#discussion_r1131217000
X-GitHub-Login: ConnorBaker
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

@SomeoneSerge remind me -- since the merge of https://github.com/NixOS/nixpkgs/pull/218265, do I not need to specify these any more?
