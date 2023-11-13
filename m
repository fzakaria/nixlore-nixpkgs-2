From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Mon, 13 Nov 2023 08:51:34 +0000
Message-ID: <256230.rc1390776384@nixpkgs.nixlore.dev>
In-Reply-To: <256230.patch.79a7186f1ce8@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev> <256230.patch.79a7186f1ce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#discussion_r1390776384
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nix-required-mounts.nix b/nixos/modules/programs/nix-required-mounts.nix
> @@ -0,0 +1,96 @@
> [...]
> +
> +  driverPaths = [
> +    # symlinks in /run/opengl-driver/lib:
> +    pkgs.addOpenGLRunpath.driverLink
> +
> +    # the actual userspace drivers in /nix/store:
> +    config.hardware.opengl.package
> +  ] ++ config.hardware.opengl.extraPackages;

It just occurred to me that I'm not explicitly mounting targets of the RUNPATHs in the userspace drivers. For instance, I cannot explain why the exact `libc` version linked to by `libcuda.so` happens to be available in the sandbox, but I suspect that's just a coincidence
