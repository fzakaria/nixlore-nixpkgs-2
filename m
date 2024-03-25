From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maa-assistant-arknights: init at 5.2.0, maa-cli: init at 0.4.4
Date: Mon, 25 Mar 2024 19:08:37 +0000
Message-ID: <254916.rc1538106937@nixpkgs.nixlore.dev>
In-Reply-To: <254916.rc1538009438@nixpkgs.nixlore.dev>
References: <254916@nixpkgs.nixlore.dev> <254916.rc1538009438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254916#discussion_r1538106937
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix b/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix
> @@ -0,0 +1,74 @@
> [...]
> +    libcufft # cufft.h
> +    cudnn # cudnn.h
> +    cuda_cudart
> +  ]);
> +
> +  cmakeFlags = [
> +    (lib.cmakeFeature "CMAKE_BUILD_TYPE" "None")
> +    (lib.cmakeFeature "BUILD_SHARED_LIBS" "ON")

https://github.com/NixOS/nixpkgs/blob/0bd5219253de5d3b20b255edb50fa1dadaf8c81a/lib/strings.nix#L789-L791

`cmakeBool` seems return a `TRUE`, not `ON`. Anyway i'll give it a try.
