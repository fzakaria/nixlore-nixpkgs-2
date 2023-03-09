From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torchvision: fix #217878; migrate to cudaPackages
Date: Thu, 09 Mar 2023 20:31:31 +0000
Message-ID: <218035.rc1131558852@nixpkgs.nixlore.dev>
In-Reply-To: <218035.patch.ed00c38e0a48@nixpkgs.nixlore.dev>
References: <218035@nixpkgs.nixlore.dev> <218035.patch.ed00c38e0a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218035#discussion_r1131558852
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchvision/default.nix b/pkgs/development/python-modules/torchvision/default.nix
> @@ -34,24 +52,29 @@ in buildPythonPackage rec {
> [...]
> -
> -  TORCHVISION_INCLUDE = "${libjpeg_turbo.dev}/include/";
> -  TORCHVISION_LIBRARY = "${libjpeg_turbo}/lib/";
> +    ++ lib.optional cudaSupport cuda-native-redist;
>  
>    buildInputs = [ libjpeg_turbo libpng ]
> -    ++ lib.optionals cudaSupport [ cudnn ];
> +    ++ lib.optional cudaSupport cuda-redist;

please prefer `optionals`. See https://discourse.nixos.org/t/lib-optional-considered-harmful/7081 for more info. The fact that `optional` exists at all is a bit unfortunate.
