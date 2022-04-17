From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: Installer tests for systemd stage 1
Date: Sun, 17 Apr 2022 22:14:07 +0000
Message-ID: <169113.rc851809744@nixpkgs.nixlore.dev>
In-Reply-To: <169113.rc851809119@nixpkgs.nixlore.dev>
References: <169113@nixpkgs.nixlore.dev> <169113.rc851809119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169113#discussion_r851809744
X-GitHub-Login: ElvishJerricco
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

Ideally this part will be gone and replaced by a separate commit that actually solves the issue, but sure. For now I'll make another commit.
