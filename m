From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Tue, 21 Dec 2021 22:56:52 +0000
Message-ID: <102547.c999149024@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-999149024
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jansol I think I found an issue which is what is causing my pipewire to fail to load:

```
Dec 22 11:34:44 Purple-Sunrise pipewire[2288360]: default: failed to load plugin 'librnnoise_ladspa': No such file or directory
Dec 22 11:34:44 Purple-Sunrise pipewire[2288360]: mod.filter-chain: no inputs
Dec 22 11:34:44 Purple-Sunrise pipewire[2288360]: mod.filter-chain: can't load graph: Invalid argument
Dec 22 11:34:44 Purple-Sunrise pipewire[2288360]: pw.conf: 0x557bea3d4c40: could not load mandatory module "libpipewire-module-filter-chain": Invalid argument
```

normally apps can't find ladspa plugins on nixos, and you need this in configuration.nix

```nix
{
  environment.variables = {
    VST_PATH    = "/nix/var/nix/profiles/default/lib/vst:/var/run/current-system/sw/lib/vst:~/.vst";
    LXVST_PATH  = "/nix/var/nix/profiles/default/lib/lxvst:/var/run/current-system/sw/lib/lxvst:~/.lxvst";
    LADSPA_PATH = "/nix/var/nix/profiles/default/lib/ladspa:/var/run/current-system/sw/lib/ladspa:~/.ladspa";
    LV2_PATH    = "/nix/var/nix/profiles/default/lib/lv2:/var/run/current-system/sw/lib/lv2:~/.lv2";
    DSSI_PATH   = "/nix/var/nix/profiles/default/lib/dssi:/var/run/current-system/sw/lib/dssi:~/.dssi";
  };
}
  ```

I'm not sure why these global environment variables aren't picked up via the auto start mechanism.
