From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aarch64-support for NVIDIA closed and open source drivers
Date: Tue, 11 Apr 2023 20:33:59 +0000
Message-ID: <225741.rc1163299208@nixpkgs.nixlore.dev>
In-Reply-To: <225741.rc1162879039@nixpkgs.nixlore.dev>
References: <225741@nixpkgs.nixlore.dev> <225741.rc1162879039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225741#discussion_r1163299208
X-GitHub-Login: Artturin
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

https://nixos.org/manual/nixpkgs/stable/#var-meta-platforms
