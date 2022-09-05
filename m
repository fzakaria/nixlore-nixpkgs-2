From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darknet: init at 2022-05-05
Date: Mon, 05 Sep 2022 13:33:19 +0000
Message-ID: <170794.rc962913705@nixpkgs.nixlore.dev>
In-Reply-To: <170794.patch.2ef923849fa3@nixpkgs.nixlore.dev>
References: <170794@nixpkgs.nixlore.dev> <170794.patch.2ef923849fa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170794#discussion_r962913705
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/darknet/default.nix b/pkgs/misc/darknet/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  ;
> +
> +  makeFlags = [
> +    "GPU=${bool2str enableCuda}"
> +    "CUDNN=${bool2str enableCuDNN}"
> +    "OPENCV=${bool2str enableOpenCV}"
> +    "OPENMP=${bool2str enableOpenMP}"
> +    "DEBUG=${bool2str enableDebug}" # is there any nixpkgs specific way to enable debugging that could propagate to this?

Yes, you can use `NIX_DEBUG`. However I am not sure if you can capture it on Nix (it is exposed in the shell environment inside the phases).
