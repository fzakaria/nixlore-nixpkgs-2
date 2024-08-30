From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: Support fileSystems.<name>.depends with fstab-generator
Date: Fri, 30 Aug 2024 18:26:53 +0000
Message-ID: <233707.rc1739232907@nixpkgs.nixlore.dev>
In-Reply-To: <233707.patch.c653608dcd31@nixpkgs.nixlore.dev>
References: <233707@nixpkgs.nixlore.dev> <233707.patch.c653608dcd31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233707#discussion_r1739232907
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/overlayfs.nix b/nixos/modules/tasks/filesystems/overlayfs.nix
> @@ -123,18 +127,29 @@ in
> [...]
> +                (fs.overlay.lowerdir != null && fs.overlay.upperdir == null)
> +                -> (lib.length fs.overlay.lowerdir) >= 2;
> +              message = "A read-only overlay (without an `upperdir`) requires at least 2 `lowerdir`s: ${fs.mountPoint}";
> +            }
> +          ]) overlayFileSystems
> +        )
> +        ++ lib.mapAttrsToList (_: fs: {
> +          assertion = fs.upperdir == null -> config.boot.initrd.systemd.enable;

_This_ is nice and clear as an implication.
