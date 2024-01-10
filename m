From: "JimJ92120" <JimJ92120@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declaratively configure LXC containers
Date: Wed, 10 Jan 2024 14:43:40 +0000
Message-ID: <91058.c1884981410@nixpkgs.nixlore.dev>
In-Reply-To: <91058@nixpkgs.nixlore.dev>
References: <91058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91058#issuecomment-1884981410
X-GitHub-Login: JimJ92120
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

how about

- a `systemd` service to run after `systemd.services.lxd-preseed`:  
   https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/lxd.nix#L229
- a `system.userActivationScripts` script:
  https://search.nixos.org/options?channel=23.05&show=system.userActivationScripts&from=0&size=50&sort=relevance&type=packages&query=system.userActivationScripts

```nix
let
  # run `which lxc` to get `lxc` path in container
  lxc = "/run/current-system/sw/bin/lxc";
in
{
  systemd.services.init-containers = {
    wantedBy = [ "multi-user.target" ];
    requires = [
      "lxd.service"
    ];
    after = [
      "lxd-preseed.service"
    ];
    partOf = [
      "lxd-preseed.service"
    ];

    script = ''
      ${lxc} launch images:ubuntu/22.04 ubuntu-1 --profile=test1
    '';

    serviceConfig = {
      Type = "oneshot";
    };
  };

  system.userActivationScripts = {
    init-containers = {
      text = ''
        ${lxc} launch images:ubuntu/22.04 ubuntu-2 --profile=test2
      '';
    };
  };
}
```

This does spawn the expected containers  :   
![Screenshot from 2024-01-12 13-13-16](https://github.com/NixOS/nixpkgs/assets/57893611/d5ff368f-7be8-4906-b690-bb8e45bd9dbf)  

---

Going further:

- a dedicated `profile` can be created for each containers to minimize **imperative** configurations
  https://discourse.nixos.org/t/howto-setup-lxd-on-nixos-with-nixos-guest-using-unmanaged-bridge-network-interface/21591#setting-up-lxd-2 (thanks @cdepillabout)
- container configuration can be stored into a `.yaml` and refer to that file when `lxc launch` / `lxc init`
  https://documentation.ubuntu.com/lxd/en/latest/howto/instances_create/#pass-a-configuration-file
