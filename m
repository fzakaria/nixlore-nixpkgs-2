From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome on recent master: Bluetooth links lost on boot
Date: Thu, 31 Dec 2020 06:59:51 +0000
Message-ID: <105365.c752869124@nixpkgs.nixlore.dev>
In-Reply-To: <105365@nixpkgs.nixlore.dev>
References: <105365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105365#issuecomment-752869124
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed the same issue on my machine and added the following patch, although I haven't rebooted yet to test it:
```
# configuration.nix
[config, pkgs, ... }: {
[...]
  boot.kernelPatches = [{
    # https://discourse.nixos.org/t/bluetooth-broken-in-recent-master-workaround/10051/5?u=rmcgibbo
    # https://wiki.archlinux.org/index.php/Bluetooth#Problems_with_all_BLE_devices_on_kernel_5.9+
    # https://bbs.archlinux.org/viewtopic.php?id=259954&p=2
    # https://patchwork.kernel.org/project/bluetooth/patch/20201022082304.31757-1-sathish.narasimman@intel.com/
    name = "bluetooth-fix";
    patch = builtins.fetchurl "https://patchwork.kernel.org/project/bluetooth/patch/20201022082304.31757-1-sathish.narasimman@intel.com/raw";
  }];
[...]
}
```
