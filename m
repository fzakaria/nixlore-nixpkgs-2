From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages.cudnn: migrate to redist cuda, fix missing zlib
Date: Fri, 15 Apr 2022 07:16:54 +0000
Message-ID: <168748.rc851106491@nixpkgs.nixlore.dev>
In-Reply-To: <168748.rc851102962@nixpkgs.nixlore.dev>
References: <168748@nixpkgs.nixlore.dev> <168748.rc851102962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168748#discussion_r851106491
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
> @@ -1,6 +1,8 @@
>  { stdenv
>  , lib
> -, cudatoolkit
> +, zlib
> +, autoPatchelfHook
> +, cudaPackages

Indeed. I should maybe remove `passthru.cudaPackages` then - downstream derivations should on the opposite query `cudaPackages`, not `cudnn` directly
