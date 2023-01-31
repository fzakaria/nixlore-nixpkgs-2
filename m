From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zram-generator: init at 1.1.2
Date: Tue, 31 Jan 2023 16:48:55 +0000
Message-ID: <210190.rc1092218418@nixpkgs.nixlore.dev>
In-Reply-To: <210190.rc1091099876@nixpkgs.nixlore.dev>
References: <210190@nixpkgs.nixlore.dev> <210190.rc1091099876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210190#discussion_r1092218418
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/zram-generator.nix b/nixos/tests/zram-generator.nix
> @@ -0,0 +1,17 @@
> [...]
> +    environment.etc."systemd/zram-generator.conf".text = ''
> +      [zram0]
> +      zram-size = ram / 2
> +    '';
> +    systemd.packages = [ pkgs.zram-generator ];
> +  };
> +
> +  testScript = ''

We should probably do it the same way we do `systemd-fsck@.service`

https://github.com/NixOS/nixpkgs/blob/a743cf65d36af9633fe758092e54b0ba4f1f43e7/nixos/modules/system/boot/systemd.nix#L588
