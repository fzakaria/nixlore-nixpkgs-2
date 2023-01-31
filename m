From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zram-generator: init at 1.1.2
Date: Tue, 31 Jan 2023 12:08:48 +0000
Message-ID: <210190.rc1091836240@nixpkgs.nixlore.dev>
In-Reply-To: <210190.rc1091099876@nixpkgs.nixlore.dev>
References: <210190@nixpkgs.nixlore.dev> <210190.rc1091099876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210190#discussion_r1091836240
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

Ah sorry. I think this already popped up once or twice. The check for this is in systemd `src/shared/mkfs-util.c`. It invokes `r = find_executable("mkswap", &mkfs);`

In the past, some of these were hardcoded, we used to patch these paths directly (0a41d69968cc6fe19493ec9f06c166066bcfcd45).

These days, most of this is discovered from `$PATH`. We have `0017-inherit-systemd-environment-when-calling-generators.patch`, which together with `systemd.managerEnvironment.PATH` set to `lib.makeBinPath (config.system.fsPackages ++ [cfg.package.util-linux])` should work?

I'm not sure, maybe this regressed during a3e0698bf6fd676d96b89bdb4cd54c73ea502746? @dasJ, do we even need/want that patch anymore?

Independent of that, it looks like there were also attempts to append this to the path of the `systemd-mkswap@.service`/ `systemd-makefs@.service` overrides: https://github.com/NixOS/nixpkgs/pull/120015/files#diff-50e7a8c943eedf4d488db6a69f70cea2c510359e610ec2e8479dba478d7b5011R316, which might be cleaner? (cc @ElvishJerricco)
