From: "mberndt123" <mberndt123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/stratis: initrd support for stratis root volumes
Date: Thu, 04 May 2023 21:56:54 +0000
Message-ID: <229767.rc1185554274@nixpkgs.nixlore.dev>
In-Reply-To: <229767.rc1184401257@nixpkgs.nixlore.dev>
References: <229767@nixpkgs.nixlore.dev> <229767.rc1184401257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229767#discussion_r1185554274
X-GitHub-Login: mberndt123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stratisroot.nix b/nixos/modules/system/boot/stratisroot.nix
> @@ -0,0 +1,76 @@
> [...]
> +      {
> +        assertion = lib.strings.hasPrefix "/dev/stratis/" config.fileSystems."/".device;
> +        message = "root file system must live in /dev/stratis";
> +      }
> +      {
> +        assertion = config.boot.plymouth.enable;
> +        message = "plymouth must be enabled for stratis pool password prompt";
> +      }

The stratis-rootfs-setup script that comes with systemd uses plymouth directly and not systemd-ask-password. I've created a PR to change that:
https://github.com/stratis-storage/stratisd/pull/3337
I'll remove the assertion if and when that is merged.
