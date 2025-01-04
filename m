From: "David-Kopczynski" <David-Kopczynski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Monado: Using Monado and SteamVR
Date: Sat, 04 Jan 2025 19:40:57 +0000
Message-ID: <258196.c2571393439@nixpkgs.nixlore.dev>
In-Reply-To: <258196@nixpkgs.nixlore.dev>
References: <258196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258196#issuecomment-2571393439
X-GitHub-Login: David-Kopczynski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any progress with this issue? I am currently trying to setup my Rift S and was not perfectly successful using the documentation from the wiki alone. For some reasons I had issues with the `VIT_SYSTEM_LIBRARY_PATH` as `libbasalt.so` was missing as well as the handtracking models (even though I set `WMR_HANDTRACKING = "0";` as I dont need that feature). 

After some digging around, I could get this config running with the `monado-gui` debugger: 

```nix
{
  config,
  lib,
  pkgs,
  ...
}:

{
  services.monado.enable = true;
  services.monado.defaultRuntime = true;

  environment.systemPackages = with pkgs; [ basalt-monado ];

  environment.variables = {
    STEAMVR_LH_ENABLE = "1";
    XRT_COMPOSITOR_COMPUTE = "1";
    WMR_HANDTRACKING = "0";

    VIT_SYSTEM_LIBRARY_PATH = "${pkgs.basalt-monado}/lib/libbasalt.so";
  };

  home-manager.users.${config.user}.home.file.".local/share/monado/hand-tracking-models".source =
    pkgs.fetchgit
      {
        url = "https://gitlab.freedesktop.org/monado/utilities/hand-tracking-models";
        sha256 = "x/X4HyyHdQUxn3CdMbWj5cfLvV7UyQe1D01H93UCk+M=";
        fetchLFS = true;
      };
}
```

However, sometimes I still got weird issues like `[v4l2_fs_setup_format] Could not set up format!` and steam games as well as SteamVR are not working as the OpenXR Runtime / Headset could not be found.
