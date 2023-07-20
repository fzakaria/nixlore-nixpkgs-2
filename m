From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] retroarch: auto-detect joypads
Date: Thu, 20 Jul 2023 08:42:32 +0000
Message-ID: <244339.rc1269141625@nixpkgs.nixlore.dev>
In-Reply-To: <244339.rc1268065161@nixpkgs.nixlore.dev>
References: <244339@nixpkgs.nixlore.dev> <244339.rc1268065161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244339#discussion_r1269141625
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

> But I'm not sure what to do about the corresponding --disable-update_assets and --disable-update_core_info options. Always pass them or remove them?

Keep them as build options.

> (It looks like RetroArch has --enable-*/--disable-* options for configure time configuration, and a somewhat different set of options for runtime configuration in retroarch.cfg. Some overlap exists, like the path settings, but I don't think we can build the wrapper with settings = { "disable-update_assets" = "true"; } and expect it to work.)

If my memory serves correctly what you're looking for is `{ "update_assets" = "false"; "update_core_info" = "false"; }`, but I  am not 100% sure.

> I don't think that's a good idea -- it makes us different and relies on corner case behaviour: how does RetroArch handle an immutable config file?

It is basically the whole idea of NixOS and Home-Manager modules, they always relies on how the program handle an read-only config file. This is not supposed to be a corner case behaviour, every program needs to handle when the file is not writable correctly.
