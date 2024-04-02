From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: simplify building nix store image
Date: Tue, 02 Apr 2024 12:18:11 +0000
Message-ID: <241373.rc1547756233@nixpkgs.nixlore.dev>
In-Reply-To: <241373.patch.289dd2213267@nixpkgs.nixlore.dev>
References: <241373@nixpkgs.nixlore.dev> <241373.patch.289dd2213267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241373#discussion_r1547756233
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -135,32 +135,34 @@ let
> [...]
> +        # Keep this around only as long as necessary to create the filesystem
> +        # image.
> +        nixStorePaths="$TMPDIR"/nix-store-paths
> +
> +        tar --create \
> +          --verbatim-files-from \
> +          --transform 'flags=rSh;s|nix/store/||' \
> +          --file "$nixStorePaths" \

Is it possible to pipe the tarball into `mkfs.erofs`?
