From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS: services.{openiscsi, target}, boot.iscsi-initiator: init
Date: Tue, 09 Mar 2021 20:52:52 +0000
Message-ID: <115590.rc590711030@nixpkgs.nixlore.dev>
In-Reply-To: <115590.patch.47598c476ad8@nixpkgs.nixlore.dev>
References: <115590@nixpkgs.nixlore.dev> <115590.patch.47598c476ad8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115590#discussion_r590711030
X-GitHub-Login: ajs124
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

You might not want to do that. Or do you? Hm. Ah, I remember why I implemented this: The problem is that, normally you get the `stage2Init` from the initrd. The problem is, that you're probably network booting and if you deploy the system and reboot, you want the system that you deployed and not what the server that serves the initrd has.

Anyways, this is kind of weird for that reason and might confuse users, if they do want to start the system defined in the initrd.
