From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS: services.{openiscsi, target}, boot.iscsi-initiator: init
Date: Wed, 10 Mar 2021 15:40:43 +0000
Message-ID: <115590.rc591631414@nixpkgs.nixlore.dev>
In-Reply-To: <115590.rc590711030@nixpkgs.nixlore.dev>
References: <115590@nixpkgs.nixlore.dev> <115590.rc590711030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115590#discussion_r591631414
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iscsi/root-initiator.nix b/nixos/modules/services/networking/iscsi/root-initiator.nix
> @@ -0,0 +1,136 @@
> [...]
> +        iscsiadm --mode node --targetname ${cfg.target} --login
> +      ''}
> +        pkill -9 iscsid
> +      '';
> +
> +      postMountCommands = ''
> +        ln -sfn /nix/var/nix/profiles/system/init /mnt-root/init
> +        stage2Init=/init

Hrm. Good point, I don't want this. My use case is actually where only /nix is on iscsi and an initrd is on the disk itself. I'll look at this further.
