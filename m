From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aarch64-support for NVIDIA closed and open source drivers
Date: Thu, 13 Apr 2023 19:15:00 +0000
Message-ID: <225741.rc1165932074@nixpkgs.nixlore.dev>
In-Reply-To: <225741.rc1165388770@nixpkgs.nixlore.dev>
References: <225741@nixpkgs.nixlore.dev> <225741.rc1165388770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225741#discussion_r1165932074
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -28,7 +29,7 @@
>    libsOnly ? false
>  , # don't include the bundled 32-bit libraries on 64-bit platforms,
>    # even if it’s in downloaded binary
> -  disable32Bit ? false
> +  disable32Bit ? stdenv.hostPlatform.system == "aarch64-linux"

I guess they don't, and this sets the default to disable 32-bit libraries altogether while building for aarch64-linux? Later the only place I see this is used to disable i686-bundled libraries
