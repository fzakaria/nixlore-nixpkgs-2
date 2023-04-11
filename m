From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aarch64-support for NVIDIA closed and open source drivers
Date: Tue, 11 Apr 2023 14:09:25 +0000
Message-ID: <225741.rc1162879039@nixpkgs.nixlore.dev>
In-Reply-To: <225741.patch.2a6b15d371f3@nixpkgs.nixlore.dev>
References: <225741@nixpkgs.nixlore.dev> <225741.patch.2a6b15d371f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225741#discussion_r1162879039
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -126,7 +132,9 @@ let
>        homepage = "https://www.nvidia.com/object/unix.html";
>        description = "X.org driver and kernel module for NVIDIA graphics cards";
>        license = licenses.unfreeRedistributable;
> -      platforms = [ "x86_64-linux" ] ++ optionals (!i686bundled) [ "i686-linux" ];
> +      platforms = [ "x86_64-linux" ]
> +        ++ optionals (!i686bundled) [ "i686-linux" ]
> +        ++ optionals (sha256_aarch64 != null) [ "aarch64-linux" ];

What does `meta.platforms` actually mean? because currently it appears to cover both kernel arch support as well as lib arch support
