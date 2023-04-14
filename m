From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aarch64-support for NVIDIA closed and open source drivers
Date: Fri, 14 Apr 2023 12:04:29 +0000
Message-ID: <225741.rc1166748803@nixpkgs.nixlore.dev>
In-Reply-To: <225741.rc1165388770@nixpkgs.nixlore.dev>
References: <225741@nixpkgs.nixlore.dev> <225741.rc1165388770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225741#discussion_r1166748803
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

`versionAtLeast version "391"`
Actually I noticed this takes the care of the above stuff, because 390 is the last only x86 32-bit version
