From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/udev: Add systemd stage 1 support
Date: Wed, 06 Apr 2022 10:18:01 +0000
Message-ID: <167349.rc843765049@nixpkgs.nixlore.dev>
In-Reply-To: <167349.patch.7024b4e5e369@nixpkgs.nixlore.dev>
References: <167349@nixpkgs.nixlore.dev> <167349.patch.7024b4e5e369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167349#discussion_r843765049
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -298,16 +330,46 @@ in
> [...]
> +        systemd = config.boot.initrd.systemd.package;
> +        binPackages = cfg.initrdBinPackages ++ [ config.boot.initrd.systemd.contents."/bin".source ];
> +      };
> +    };
> +    # Add the binaries as well
> +    boot.initrd.systemd.storePaths = map toString cfg.initrdBinPackages;
> +    # We need lvm2 for the device-mapper rules and we also need to add our custom rules
> +    services.udev.initrdPackages = [ pkgs.lvm2 ] ++ optional (cfg.initrdRules != "") (pkgs.writeTextFile {

Was just wondering: Do we instead want to have a `boot.initrd.services.udev` namespace?
