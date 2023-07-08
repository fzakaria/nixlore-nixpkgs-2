From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sddm: enable Wayland support
Date: Sat, 08 Jul 2023 12:17:15 +0000
Message-ID: <242009.c1627202626@nixpkgs.nixlore.dev>
In-Reply-To: <242009@nixpkgs.nixlore.dev>
References: <242009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242009#issuecomment-1627202626
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was not able to get the Wayland greeter working using KWin. Both KWin and the greeter itself seem to start, but I just see a black screen. However, I was able to get it working using Weston with the following configuration:
```nix
services.xserver.displayManager.sddm.settings = {
  General = {
    DisplayServer = "wayland";
    InputMethod = "";
  };
  Wayland.CompositorCommand = let
    xcfg = config.services.xserver;
    westonIni = (pkgs.formats.ini {}).generate "weston.ini" {
      libinput = {
        enable-tap = xcfg.libinput.mouse.tapping;
        left-handed = xcfg.libinput.mouse.leftHanded;
      };
      keyboard = {
        keymap_model = xcfg.xkbModel;
        keymap_layout = xcfg.layout;
        keymap_variant = xcfg.xkbVariant;
        keymap_options = xcfg.xkbOptions;
      };
    };
  in "${pkgs.weston}/bin/weston --shell=fullscreen-shell.so -c ${westonIni}";
};
```

Unfortunately, Weston does not read the keyboard/libinput settings from the usual locations itself, and needs a configuration file. However, this configuration file can be generated from the declarative configuration file, as shown above for what I thought are the most important options. The greeter for some reason still claims the keyboard layout is US English (lol), but typing confirms that the correct layout was picked up.

I did not get the virtual keyboard working even with Weston, so the configuration still has `InputMethod = ""`.
