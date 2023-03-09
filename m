From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiny-cuda-nn,python3Packages.tiny-cuda-nn: init 1.6
Date: Thu, 09 Mar 2023 20:22:01 +0000
Message-ID: <218166.rc1131549885@nixpkgs.nixlore.dev>
In-Reply-To: <218166.patch.aacbb6d021d6@nixpkgs.nixlore.dev>
References: <218166@nixpkgs.nixlore.dev> <218166.patch.aacbb6d021d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218166#discussion_r1131549885
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/tiny-cuda-nn/default.nix b/pkgs/development/libraries/science/math/tiny-cuda-nn/default.nix
> @@ -0,0 +1,156 @@
> [...]
> +      with pythonPackages; [
> +        torch
> +      ]
> +    );
> +
> +    # NOTE: We cannot use pythonImportsCheck for this module because it uses torch to immediately
> +    #   initailize CUDA. We cannot assume that at the time we run the check phase, the user has an
> +    #   NVIDIA GPU available.

Not only that but GPU access is not allowed in the nix build environment
