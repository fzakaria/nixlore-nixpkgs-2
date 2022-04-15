From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Properly shut down the system
Date: Fri, 15 Apr 2022 14:58:43 +0000
Message-ID: <168774.rc851317155@nixpkgs.nixlore.dev>
In-Reply-To: <168774.rc851286514@nixpkgs.nixlore.dev>
References: <168774@nixpkgs.nixlore.dev> <168774.rc851286514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168774#discussion_r851317155
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -378,6 +378,8 @@ In addition to numerous new and upgraded packages, this release has the followin
> 
>  - `systemd-nspawn@.service` settings have been reverted to the default systemd behaviour. User namespaces are now activated by default. If you want to keep running nspawn containers without user namespaces you need to set `systemd.nspawn.<name>.execConfig.PrivateUsers = false`
> 
> +- `systemd-shutdown` is now properly linked on shutdown to unmount all filesystems and device mapper devices cleanly. This can be disabled using `boot.systemd.shutdown.enable`.

No, that also works with the old initrd. There is nothing that relates to the new one
