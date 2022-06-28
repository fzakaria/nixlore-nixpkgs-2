From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Install nvidia-driver libraries needed by Proton to support DLSS
Date: Tue, 28 Jun 2022 15:08:00 +0000
Message-ID: <179355.rc908602507@nixpkgs.nixlore.dev>
In-Reply-To: <179355.patch.160aaf5dd3a7@nixpkgs.nixlore.dev>
References: <179355@nixpkgs.nixlore.dev> <179355.patch.160aaf5dd3a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179355#discussion_r908602507
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh
> @@ -119,6 +119,10 @@ installPhase() {
>              fi
>          fi
>  
> +        # Install libraries needed by Proton to support DLSS
> +        mkdir -p $i/lib/nvidia/wine
> +        cp -p nvngx.dll _nvngx.dll $i/lib/nvidia/wine/

Can you use `install` instead 🤔 ?

That way, you don't even need to create the directory manually (there is a flag that I don't remember that automatically creates the target directory).
