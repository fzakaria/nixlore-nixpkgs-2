From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] retroarch: auto-detect joypads
Date: Thu, 20 Jul 2023 08:17:51 +0000
Message-ID: <244339.rc1269111846@nixpkgs.nixlore.dev>
In-Reply-To: <244339.rc1268065161@nixpkgs.nixlore.dev>
References: <244339@nixpkgs.nixlore.dev> <244339.rc1268065161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244339#discussion_r1269111846
X-GitHub-Login: bjornfor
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

> I think we can drop [this patch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/emulators/retroarch/use-default-values-for-libretro_info_path-assets_directory.patch) and the --with-assert_dir/--with-core_info_dir.

Yes.

But I'm not sure what to do about the corresponding `--disable-update_assets` and `--disable-update_core_info` options. Always pass them or remove them?

(It looks like RetroArch has `--enable-*/--disable-*` options for configure time configuration, and a somewhat different set of options for runtime configuration in retroarch.cfg. Some overlap exists, like the path settings, but I don't think we can build the wrapper with `settings = { "disable-update_assets" = "true"; }` and expect it to work.)

> I think the easiest way to do so is to create a module (either a NixOS or Home-Manager module [...]

I don't think that's a good idea -- it makes us different and relies on corner case behaviour: how does RetroArch handle an immutable config file?

I want this fixed upstream: retroarch should only write stuff to ~/.config/retroarch/retroarch.cfg when it *differs from the built-in config*. I think it's fine for the file to be managed imperatively -- either by user actions in $EDITOR or RetroArch UI -- as long as it only contains the settings the user has changed and not a full state dump from the application.
