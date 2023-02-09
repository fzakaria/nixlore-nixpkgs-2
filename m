From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Systemd stage 1 fsck
Date: Thu, 09 Feb 2023 17:43:04 +0000
Message-ID: <208269.rc1101823252@nixpkgs.nixlore.dev>
In-Reply-To: <208269.rc1101775641@nixpkgs.nixlore.dev>
References: <208269@nixpkgs.nixlore.dev> <208269.rc1101775641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208269#discussion_r1101823252
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
> @@ -155,27 +158,54 @@ let
> [...]
> -      + " " + (optionalString (!excludeChecks)
> -        ("0 " + (if skipCheck fs then "0" else if fs.mountPoint == "/" then "1" else "2")))
> +      + " 0 " + (if skipCheck fs then "0" else if fs.mountPoint == "/" then "1" else "2")
>        + "\n"
>      ) fstabFileSystems;
>  
>      initrdFstab = pkgs.writeText "initrd-fstab" (makeFstabEntries (filter utils.fsNeededForBoot fileSystems) {
>        rootPrefix = "/sysroot";

Ah, I should have read the code a bit closer. Systemd does not intelligently handle bind-mounts in fstab and that's something they would need to fix on their side

Linking this relevant issue and PR for cross-referencing: systemd/systemd#6827 systemd/systemd#7894

Feel free to mark this review resolved then (I cannot mark my own reviews resolved because yay GitHub)
