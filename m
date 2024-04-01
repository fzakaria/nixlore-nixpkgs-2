From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: simplify building nix store image
Date: Mon, 01 Apr 2024 23:19:32 +0000
Message-ID: <241373.rc1546955729@nixpkgs.nixlore.dev>
In-Reply-To: <241373.rc1543549683@nixpkgs.nixlore.dev>
References: <241373@nixpkgs.nixlore.dev> <241373.rc1543549683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241373#discussion_r1546955729
X-GitHub-Login: nikstur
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

Indeed building a tar seems to be a little faster. On my machine running the test now takes 11s vs 13s before. This gets it much closer to the old regex times (10s).
