From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zram-generator: init at 1.1.2
Date: Wed, 01 Feb 2023 06:30:24 +0000
Message-ID: <210190.rc1092811265@nixpkgs.nixlore.dev>
In-Reply-To: <210190.rc1091099876@nixpkgs.nixlore.dev>
References: <210190@nixpkgs.nixlore.dev> <210190.rc1091099876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210190#discussion_r1092811265
X-GitHub-Login: NickCao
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

Isn't `config.system.path` like containing everything, far beyond the limited set required by `systemd-fsck`. `config.system.fsPackages` is a more reasonable choice.
