From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] retroarch: auto-detect joypads
Date: Wed, 19 Jul 2023 15:36:22 +0000
Message-ID: <244339.rc1268254878@nixpkgs.nixlore.dev>
In-Reply-To: <244339.rc1268065161@nixpkgs.nixlore.dev>
References: <244339@nixpkgs.nixlore.dev> <244339.rc1268065161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244339#discussion_r1268254878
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

@thiagokokada:
> [...] I remember trying a few of the flags in RetroArch and they did not work (they're not updated when the path changed when e.g. a new release), but I am not sure if I tried --appendconfig.

--appendconfig= seems to win over $HOME/.config/retroarch/retroarch.cfg and internal built-in settings. And settings in it get updated/reflected back into retroarch.cfg. So retroarch.cfg still represents the truth, but it might get programmatically updated when retroarch is started with a new --appendconfig=.

> I would say you should try to submit the changes anyway, [...]

 I'm not very enthusiastic/motivated now that I know about `--appendconfig=`. The `--with-joypad_autoconfig_dir=` patch I was testing was basically copy paste from your `--with-assert_dir=` patch (https://github.com/libretro/RetroArch/commit/894c44c5ea7f1eada9207be3c29e8d5c0a7a9e1f). And having to patch upstream for each path/setting we'd like to configure at build-time seems like a bad idea.

What I would consider though (but very low on my TODO list) is letting users own ~/.config/retroarch/retroarch.cfg. Currently it's a weird mix of application and user owned data, as the application dumps all its state/settings there, and then never update it again (leaving the ownership/maintenance to users). IMHO that file should be empty by default and only settings the user explicitly wanted to change should be stored there. At that point, one could share retroarch.cfg across systems / package managers.
