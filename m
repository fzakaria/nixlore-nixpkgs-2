From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] retroarch: auto-detect joypads
Date: Wed, 19 Jul 2023 15:44:05 +0000
Message-ID: <244339.rc1268270845@nixpkgs.nixlore.dev>
In-Reply-To: <244339.rc1268065161@nixpkgs.nixlore.dev>
References: <244339@nixpkgs.nixlore.dev> <244339.rc1268065161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244339#discussion_r1268270845
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/retroarch/wrapper.nix b/pkgs/applications/emulators/retroarch/wrapper.nix
> @@ -3,16 +3,28 @@
> [...]
> +  settingsPath = runCommand "declarative-retroarch.cfg"
> +    {
> +      value = lib.concatStringsSep "\n" (lib.mapAttrsToList (n: v: "${n} = \"${v}\"") settings);
> +      passAsFile = [ "value" ];
> +    }
> +    ''
> +      cp "$valuePath" "$out"
> +    '';

> --appendconfig= seems to win over $HOME/.config/retroarch/retroarch.cfg and internal built-in settings. And settings in it get updated/reflected back into retroarch.cfg. So retroarch.cfg still represents the truth, but it might get programmatically updated when retroarch is started with a new --appendconfig=.

If what you're saying is true (that `--appendconfig` has priority over user config), I think we can drop [this patch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/emulators/retroarch/use-default-values-for-libretro_info_path-assets_directory.patch) and the `--with-assert_dir`/`--with-core_info_dir`. This would be useful already.

If you could do this I would be grateful, otherwise I will probably leave this at my TODO list when the next version of RetroArch comes.

> IMHO that file should be empty by default and only settings the user explicitly wanted to change should be stored there. At that point, one could share retroarch.cfg across systems / package managers.

I think the easiest way to do so is to create a module (either a NixOS or Home-Manager module, for NixOS I think RetroArch supports configs in `/etc/retroarch/retroarch.conf` too). Using either of those will create a read-only file that should be immutable.

I hope RetroArch itself fails gracefully once it can't write the config file, but if it doesn't I think this would be a patch upstream would easily accept.
