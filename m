From: "David-Kopczynski" <David-Kopczynski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Monado: Using Monado and SteamVR
Date: Sat, 12 Apr 2025 20:33:51 +0000
Message-ID: <258196.c2799029584@nixpkgs.nixlore.dev>
In-Reply-To: <258196@nixpkgs.nixlore.dev>
References: <258196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258196#issuecomment-2799029584
X-GitHub-Login: David-Kopczynski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bumping the above, I'm in the same state. I had pretty much the same issues also with a Rift S and arrived at a similar config. Monado crashes for me when launching any Steam game.

I finally fixed my config and got my Rift S working! You can easily test it with Steam games (after updating the LAUNCH OPTIONS) or using `nix-shell -p openxr-loader --run "hello_xr -g Vulkan"`. However, it is very choppy on my machine... not sure if my GPU is not powerful enough (2070 Super) or the USB port flawed. Also, thaytan's repository is being actively worked on (you might need to update the hash in the future) -- *the default monado package cannot track the controller position for the Rift S*:

```nix
{
  config,
  lib,
  pkgs,
  ...
}:

{
  # Monado can be run with the following commands:
  #   systemctl --user start monado.service
  #   systemctl --user stop monado.{service,socket}
  #   journalctl --user --follow --unit monado.service
  # Games require LAUNCH OPTIONS: "env PRESSURE_VESSEL_FILESYSTEMS_RW=$XDG_RUNTIME_DIR/monado_comp_ipc %command%"
  services.monado.enable = true;
  services.monado.defaultRuntime = true;
  services.monado.package =
    with pkgs;
    monado.overrideAttrs (
      finalAttrs: previousAttrs: {
        src = fetchFromGitLab {
          domain = "gitlab.freedesktop.org";
          owner = "thaytan";
          repo = "monado";
          rev = "dev-constellation-controller-tracking";
          hash = "sha256-o9JI2vCuDHEI6MNIWjbw7HGUBsnRQo58AUtDw1XUgw8=";
        };

        patches = [ ];
      }
    );

  systemd.user.services."monado".environment = {
    STEAMVR_LH_ENABLE = "1";
    XRT_COMPOSITOR_COMPUTE = "1";
    WMR_HANDTRACKING = "0";

    # Enable debugging if needed
    XRT_DEBUG_GUI = "0";
  };

  # OpenXR discovery
  home-manager.users."$USER".xdg.configFile."openxr/1/active_runtime.json".source =
    "${config.services.monado.package}/share/openxr/1/openxr_monado.json";

  home-manager.users."$USER".xdg.configFile."openvr/openvrpaths.vrpath".text = builtins.toJSON {
    config = [ "${config.home-manager.users."$USER".xdg.dataHome}/Steam/config" ];
    external_drivers = null;
    jsonid = "vrpathreg";
    log = [ "${config.home-manager.users."$USER".xdg.dataHome}/Steam/logs" ];
    runtime = [ "${with pkgs; opencomposite}/lib/opencomposite" ];
    version = 1;
  };

  # Hand tracking models (otherwise monado will crash)
  home-manager.users."$USER".home.file.".local/share/monado/hand-tracking-models".source =
    pkgs.fetchgit
      {
        url = "https://gitlab.freedesktop.org/monado/utilities/hand-tracking-models";
        sha256 = "sha256-x/X4HyyHdQUxn3CdMbWj5cfLvV7UyQe1D01H93UCk+M=";
        fetchLFS = true;
      };
}
```

ps. I am using home-manager. You might need to place the files manually at the given locations within `.config/`/`.local/` or update the `$USER`.
