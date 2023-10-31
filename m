From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Tue, 31 Oct 2023 16:58:06 +0000
Message-ID: <256230.rc1377905681@nixpkgs.nixlore.dev>
In-Reply-To: <256230.rc1377575430@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev> <256230.rc1377575430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#discussion_r1377905681
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/package.nix b/pkgs/by-name/ni/nix-required-mounts/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +      "/dev/video*"
> +      "/dev/dri"
> +    ];
> +    cuda.onFeatures = [ "cuda" ];
> +    cuda.paths = opengl.paths ++ [
> +      "/dev/nvidia*"
> +    ];
> +  }

Indeed. The package and the module end up being different because the module also includes the symlink targets in the nix store, whereas the package in principle could be used on a fhs machine.

But maybe I just put the shared part into the passthru, should be safe
