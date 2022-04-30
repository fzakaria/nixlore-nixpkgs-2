From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: Installer tests for systemd stage 1
Date: Sat, 30 Apr 2022 20:20:49 +0000
Message-ID: <169113.rc862392915@nixpkgs.nixlore.dev>
In-Reply-To: <169113.patch.f3f2e55e594f@nixpkgs.nixlore.dev>
References: <169113@nixpkgs.nixlore.dev> <169113.patch.f3f2e55e594f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169113#discussion_r862392915
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/channel.nix b/nixos/modules/installer/cd-dvd/channel.nix
> @@ -39,7 +39,8 @@ in
>          echo "unpacking the NixOS/Nixpkgs sources..."
>          mkdir -p /nix/var/nix/profiles/per-user/root
>          ${config.nix.package.out}/bin/nix-env -p /nix/var/nix/profiles/per-user/root/channels \
> -          -i ${channelSources} --quiet --option build-use-substitutes false
> +          -i ${channelSources} --quiet --option build-use-substitutes false \
> +          ${optionalString config.boot.initrd.systemd.enable "--option sandbox false"} # There's an issue with pivot_root

https://github.com/NixOS/nixpkgs/projects/51#card-81336502
