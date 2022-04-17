From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hw-probe: init at 1.6.4
Date: Sun, 17 Apr 2022 15:08:17 +0000
Message-ID: <168787.rc851768751@nixpkgs.nixlore.dev>
In-Reply-To: <168787.patch.75424ac7939a@nixpkgs.nixlore.dev>
References: <168787@nixpkgs.nixlore.dev> <168787.patch.75424ac7939a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168787#discussion_r851768751
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/hw-probe/default.nix b/pkgs/tools/system/hw-probe/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +, dmidecode
> +, smartmontools
> +, pciutils
> +, usbutils
> +, edid-decode
> +
> +# Conditionally recommended
> +, systemdSupport ? config.systemdSupport or stdenv.hostPlatform.isLinux

If this is agreeable to other contributors I'll follow up with a PR to add `systemdSupport ? config.systemdSupport or stdenv.hostPlatform.isLinux` to other packages that have this flag.

Following the [advice in the manual](https://nixos.org/manual/nixpkgs/stable/#ssec-cross-platform-parameters) I've opted to go with `stdenv.hostPlatform.isLinux` instead of `stdenv.isLinux`.
