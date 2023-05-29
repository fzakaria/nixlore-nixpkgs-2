From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix build of some GUI apps when cudaSupport is enabled
Date: Mon, 29 May 2023 06:32:17 +0000
Message-ID: <234731.rc1208966681@nixpkgs.nixlore.dev>
In-Reply-To: <234731.patch.fe12b14ffdad@nixpkgs.nixlore.dev>
References: <234731@nixpkgs.nixlore.dev> <234731.patch.fe12b14ffdad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234731#discussion_r1208966681
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/digikam/default.nix b/pkgs/applications/graphics/digikam/default.nix
> @@ -109,7 +112,10 @@ mkDerivation rec {
>      marble
>      oxygen
>      threadweaver
> -  ];
> +  ] ++ lib.optionals cudaSupport (with cudaPackages; [
> +    cuda_nvcc

Does this work without `cuda_nvcc`? Otherwise, does it work with `cuda_nvcc` in `nativeBuildInputs` instead?
