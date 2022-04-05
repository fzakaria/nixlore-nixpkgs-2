From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: systemd: initrd: add support for luks
Date: Tue, 05 Apr 2022 09:22:09 +0000
Message-ID: <167231.rc842565168@nixpkgs.nixlore.dev>
In-Reply-To: <167231.rc842152493@nixpkgs.nixlore.dev>
References: <167231@nixpkgs.nixlore.dev> <167231.rc842152493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167231#discussion_r842565168
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/initrd-systemd-luks.nix b/nixos/modules/system/boot/initrd-systemd-luks.nix
> @@ -0,0 +1,50 @@
> [...]
> +      ];
> +
> +      contents = {
> +        "/etc/crypttab".text = crypttab;
> +      };
> +
> +      storePaths = [
> +        "${systemd}/lib/systemd/systemd-cryptsetup"

We have `systemdStage1` now
