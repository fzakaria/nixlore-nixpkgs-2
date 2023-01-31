From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP]: initrd: Use systemd
Date: Tue, 31 Jan 2023 16:44:44 +0000
Message-ID: <120015.rc1092213315@nixpkgs.nixlore.dev>
In-Reply-To: <120015.rc1091835472@nixpkgs.nixlore.dev>
References: <120015@nixpkgs.nixlore.dev> <120015.rc1091835472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120015#discussion_r1092213315
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
> @@ -327,6 +297,29 @@ in
> [...]
> +    # IgnoreOnIsolate, the Requires dependency between sysroot.mount
> +    # and systemd-makefs@dev-vda.service causes the file system to be
> +    # unmounted when the service is stopped by the isolate command.
> +    boot.initrd.unitOverrides."systemd-makefs@.service".mke2fs = pkgs.writeText "mke2fs.conf" ''
> +      [Unit]
> +      IgnoreOnIsolate=yes
> +      [Service]
> +      Environment=PATH=${lib.concatMapStringsSep ":" (p: "${lib.getBin p}/bin") config.system.fsPackages}

@flokli I believe it's covered by the DefaultEnvironment in system.conf
