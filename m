From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nvidia-open: init at 515.43.04
Date: Fri, 13 May 2022 04:08:30 +0000
Message-ID: <172660.rc871983655@nixpkgs.nixlore.dev>
In-Reply-To: <172660.rc871933354@nixpkgs.nixlore.dev>
References: <172660@nixpkgs.nixlore.dev> <172660.rc871933354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172660#discussion_r871983655
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh
> @@ -147,6 +147,11 @@ installPhase() {
>          fi
>      fi
>  
> +    if [ -n "$firmware" ]; then
> +        # Install the GSP firmware

It's a riscv binary signed by nvidia that runs on a co-processor found on newer generations of NVIDIA GPUs, which can handle the GPU initialization and other secret sauces.
