From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Mon, 13 Nov 2023 12:58:22 +0000
Message-ID: <256230.rc1391083788@nixpkgs.nixlore.dev>
In-Reply-To: <256230.rc1390776384@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev> <256230.rc1390776384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#discussion_r1391083788
X-GitHub-Login: Kiskae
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

You probably need to use https://nixos.org/manual/nix/stable/language/advanced-attributes#adv-attr-exportReferencesGraph to get the complete closure of the driver runtime.
