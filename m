From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: pin aiounifi to v28
Date: Thu, 25 Nov 2021 03:47:09 +0000
Message-ID: <144119.c978799163@nixpkgs.nixlore.dev>
In-Reply-To: <144119@nixpkgs.nixlore.dev>
References: <144119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144119#issuecomment-978799163
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt  Finally got back to this, here's the config.

ha.nix

```nix
{ config, lib, pkgs, modulesPath, ... }:

with lib;

{
  imports = [
    "${modulesPath}/virtualisation/qemu-vm.nix"
  ];
  virtualisation.memorySize = 2000;
  virtualisation.cores = 2;

  services.home-assistant = {
    enable = true;

    package = pkgs.home-assistant.override {
      extraPackages = ps: with ps; [ pymysql ];
    };

    configDir = "/var/lib/hass";
    config = {
      default_config = { };
    };
  };
}
```

Building the config gives a bunch of errors compiling some broken python packages.

```
$ nix-store --query --requisites \
  $(nix-instantiate ./nixos -A config.system.build.vm -I nixos-config=ha.nix) \
  | grep azure
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/8is8byn91zwm9lr1gs00094dslr9v72h-aioazuredevops-1.3.5.tar.gz.drv
/nix/store/kpbw6xhv5ypwdlid9b4290r73pcwnbvh-azure-core-1.20.1.zip.drv
/nix/store/fsmqqhk2w0vwjdn6hdai8llpqmv2y3yy-python3.9-azure-core-1.20.1.drv
/nix/store/r1y88plllzpn4bplr03kcds59dzzahbp-azure-eventhub-5.6.1.zip.drv
/nix/store/dkby2pm7r3a87kh01jsx3svhs2ccyn9x-python3.9-azure-eventhub-5.6.1.drv
/nix/store/qw8j2zmy72imgsaxzrvlq2lfbla58n6b-python3.9-aioazuredevops-1.3.5.drv
```

(grepped for azure just because it's 1 thing I think shouldn't be there but it looks like it probably has everything in `component-packages.nix`)
