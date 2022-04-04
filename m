From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: systemd: initrd: add support for luks
Date: Mon, 04 Apr 2022 21:24:22 +0000
Message-ID: <167231.rc842152493@nixpkgs.nixlore.dev>
In-Reply-To: <167231.patch.d97a8c47e764@nixpkgs.nixlore.dev>
References: <167231@nixpkgs.nixlore.dev> <167231.patch.d97a8c47e764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167231#discussion_r842152493
X-GitHub-Login: ElvishJerricco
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

I believe we'll need to enable cryptsetup in the systemd build. Something like `systemd.override { withCryptsetup = true; }`. We probably want to put that under a top level package name in `all-packages.nix` to make sure it's cached by Hydra.
