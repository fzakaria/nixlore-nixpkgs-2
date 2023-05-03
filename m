From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/stratis: initrd support for stratis root volumes
Date: Wed, 03 May 2023 23:36:07 +0000
Message-ID: <229767.rc1184401257@nixpkgs.nixlore.dev>
In-Reply-To: <229767.patch.765349d3450b@nixpkgs.nixlore.dev>
References: <229767@nixpkgs.nixlore.dev> <229767.patch.765349d3450b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229767#discussion_r1184401257
X-GitHub-Login: ElvishJerricco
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

This assertion is probably not true. If it's using `systemd-ask-password`, then any ask-password agent will work, such as the console one that systemd stage 1 has by default. Can you verify whether or not that's correct?
