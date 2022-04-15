From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cudnn: use libcublas if available
Date: Fri, 15 Apr 2022 18:03:35 +0000
Message-ID: <168755.rc851413274@nixpkgs.nixlore.dev>
In-Reply-To: <168755.patch.163a1ddcd21d@nixpkgs.nixlore.dev>
References: <168755@nixpkgs.nixlore.dev> <168755.patch.163a1ddcd21d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168755#discussion_r851413274
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
> @@ -1,8 +1,11 @@
>  { stdenv
>  , lib
> -, cudatoolkit
> +, cudatoolkit ? null
> +, libcublas ? null
> +, zlib ? null

Required regardless of which cudatoolkit distribution: cudnn on master _is_ broken
