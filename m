From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aarch64-support for NVIDIA closed and open source drivers
Date: Tue, 11 Apr 2023 20:47:45 +0000
Message-ID: <225741.rc1163314437@nixpkgs.nixlore.dev>
In-Reply-To: <225741.rc1162879039@nixpkgs.nixlore.dev>
References: <225741@nixpkgs.nixlore.dev> <225741.rc1162879039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225741#discussion_r1163314437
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

Then `!i686bundled` should actually be `sha256_32bit != null`, since `i686bundled` is an overloaded variable that also is false if `disable32Bit` is true.

That would make it accurately reflect what kind of binary packages are available.
