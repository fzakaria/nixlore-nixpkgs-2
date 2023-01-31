From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zram-generator: init at 1.1.2
Date: Tue, 31 Jan 2023 23:57:15 +0000
Message-ID: <210190.rc1092608885@nixpkgs.nixlore.dev>
In-Reply-To: <210190.rc1091099876@nixpkgs.nixlore.dev>
References: <210190@nixpkgs.nixlore.dev> <210190.rc1091099876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210190#discussion_r1092608885
X-GitHub-Login: flokli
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

Ok, so this means this should get a small nixos module that does set it for us?
