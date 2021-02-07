From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Sun, 07 Feb 2021 20:55:00 +0000
Message-ID: <109561.c774759374@nixpkgs.nixlore.dev>
In-Reply-To: <109561@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#issuecomment-774759374
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are the exact settings I use to test using nixos-shell:
```nix
{ pkgs, cfg, ... }: {
  boot.kernelPackages = pkgs.linuxPackages_latest;
  nixos-shell.mounts = {
    mountHome = false;
    mountNixProfile = false;
    cache = "none"; # default is "loose"
  };
  virtualisation.qemu.networkingOptions = [
    # We need to re-define our usermode network driver
    # since we are overriding the default value.
    "-net nic,netdev=user.0,model=virtio"
    # Than we can use qemu's hostfwd option to forward ports.
    "-netdev user,id=user.0,hostfwd=tcp::8008-:8008"
  ];
  services.matrix-dendrite.enable=true;
  services.matrix-dendrite.settings.global.server_name = "test-nixos-server";
  services.matrix-dendrite.settings.client_api.registration_disabled = false;
}
```
You then register by pointing element's homeserver at `http://localhost:8008` 

![Screenshot_20210207_125229](https://user-images.githubusercontent.com/13316262/107159247-aeb8bd00-6943-11eb-98cd-7f13a1840450.png)
