From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11.persistenced: fix build on master
Date: Fri, 06 Nov 2020 17:27:35 +0000
Message-ID: <102963.rc518897456@nixpkgs.nixlore.dev>
In-Reply-To: <102963.patch.aca16d25b1e5@nixpkgs.nixlore.dev>
References: <102963@nixpkgs.nixlore.dev> <102963.patch.aca16d25b1e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102963#discussion_r518897456
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/persistenced.nix b/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
> @@ -27,6 +32,9 @@ stdenv.mkDerivation rec {
>        $out/bin/nvidia-persistenced
>    '';
>  
> +  NIX_CFLAGS_COMPILE = [ "-I${libtirpc.dev}/include/tirpc" ];
> +  NIX_LDFLAGS = [ "-L${libtirpc.dev}/lib" "-ltirpc" ];

this happens by default
```suggestion
  NIX_LDFLAGS = [ "-ltirpc" ];
```

I guess the others are still needed.
