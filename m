From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Mon, 18 Apr 2022 12:37:59 +0000
Message-ID: <169116.rc852089686@nixpkgs.nixlore.dev>
In-Reply-To: <169116.rc851965220@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.rc851965220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r852089686
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -364,7 +356,7 @@ in {
>  
>          "/etc/systemd/system.conf".text = ''
>            [Manager]
> -          DefaultEnvironment=PATH=/bin:/sbin ${optionalString (isBool cfg.emergencyAccess && cfg.emergencyAccess) "SYSTEMD_SULOGIN_FORCE=1"}

Sort of? I needed it because sshd requires the root account to be unlocked.
