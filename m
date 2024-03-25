From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maa-assistant-arknights: init at 5.2.0, maa-cli: init at 0.4.4
Date: Mon, 25 Mar 2024 14:50:43 +0000
Message-ID: <254916.rc1537722543@nixpkgs.nixlore.dev>
In-Reply-To: <254916.patch.bb69f630bf6c@nixpkgs.nixlore.dev>
References: <254916@nixpkgs.nixlore.dev> <254916.patch.bb69f630bf6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254916#discussion_r1537722543
X-GitHub-Login: wegank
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
> +    "-DCMAKE_BUILD_TYPE=None"
> +    "-DBUILD_SHARED_LIBS=ON"

Can they be refactored using `lib.cmakeFeature` or `lib.cmakeBool`?
