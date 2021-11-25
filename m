From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tensorflow: 2.4.2 -> 2.7.0
Date: Thu, 25 Nov 2021 11:51:58 +0000
Message-ID: <147081.rc756822504@nixpkgs.nixlore.dev>
In-Reply-To: <147081.patch.148be0ecca65@nixpkgs.nixlore.dev>
References: <147081@nixpkgs.nixlore.dev> <147081.patch.148be0ecca65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147081#discussion_r756822504
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -28,7 +28,7 @@
>  , avx2Support  ? stdenv.hostPlatform.avx2Support
>  , fmaSupport   ? stdenv.hostPlatform.fmaSupport
>  # Darwin deps
> -, Foundation, Security
> +, Foundation, Security, cctools, llvmPackages_11
>  }:
>  
>  assert cudaSupport -> cudatoolkit != null

Those packages are never null unless you override them to null. Also this hides bugs and typos.
