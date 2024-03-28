From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: simplify building nix store image
Date: Thu, 28 Mar 2024 19:42:14 +0000
Message-ID: <241373.rc1543549683@nixpkgs.nixlore.dev>
In-Reply-To: <241373.patch.289dd2213267@nixpkgs.nixlore.dev>
References: <241373@nixpkgs.nixlore.dev> <241373.patch.289dd2213267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241373#discussion_r1543549683
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -135,32 +135,32 @@ let
> [...]
> +
> +        # Keep this around only as long as necessary to create the filesystem
> +        # image.
> +        nixStorePaths="$TMPDIR"/nix-store-paths
> +        mkdir -p "$nixStorePaths"
> +
> +        <${hostPkgs.closureInfo { rootPaths = [ config.system.build.toplevel regInfo ]; }}/store-paths \
> +          xargs cp --archive --target-directory "$nixStorePaths"

`mkfs.erofs --tar` should be able to read from a tarball, which means that we should be able to control the contents quite well without having to copy the store paths in advance.
Have you tried that? It could be faster.
