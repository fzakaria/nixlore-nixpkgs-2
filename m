From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Properly shut down the system
Date: Fri, 15 Apr 2022 14:01:01 +0000
Message-ID: <168774.rc851286514@nixpkgs.nixlore.dev>
In-Reply-To: <168774.patch.30a00c29c4b0@nixpkgs.nixlore.dev>
References: <168774@nixpkgs.nixlore.dev> <168774.patch.30a00c29c4b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168774#discussion_r851286514
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -378,6 +378,8 @@ In addition to numerous new and upgraded packages, this release has the followin
> 
>  - `systemd-nspawn@.service` settings have been reverted to the default systemd behaviour. User namespaces are now activated by default. If you want to keep running nspawn containers without user namespaces you need to set `systemd.nspawn.<name>.execConfig.PrivateUsers = false`
> 
> +- `systemd-shutdown` is now properly linked on shutdown to unmount all filesystems and device mapper devices cleanly. This can be disabled using `boot.systemd.shutdown.enable`.

This only applies if you opt in to use systemd in initrd, right? Maybe the release notes should reflect that.
