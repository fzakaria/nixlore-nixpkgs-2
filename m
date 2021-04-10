From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3s: improve zfs/docker support
Date: Sat, 10 Apr 2021 21:17:55 +0000
Message-ID: <118801.c817203516@nixpkgs.nixlore.dev>
In-Reply-To: <118801@nixpkgs.nixlore.dev>
References: <118801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118801#issuecomment-817203516
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am currently also thinking about the following setup:

```
{ config, lib, pkgs, ... }:
let
  flannel = builtins.toJSON {
    name = "cbr0";
    cniVersion = "0.3.1";
    plugins = [{
      type = "flannel";
      delegate = {
        hairpinMode = true;
        forceAddress = true;
        isDefaultGateway = true;
      };
    } {
      type = "portmap";
      capabilities = {
        portMappings = true;
      };
    }];
  };
in {
  services.k3s.enable = true;
  services.k3s.docker = lib.mkForce false;
  services.k3s.extraFlags = "--no-deploy traefik --flannel-backend=host-gw --container-runtime-endpoint unix:///run/containerd/containerd.sock";
  virtualisation.containerd.enable = true;

  virtualisation.containerd.configFile = pkgs.writeText "containerd.toml" ''
    [plugins.cri.containerd]
      snapshotter = "zfs"
    [plugins.cri.cni]
      bin_dir = "${pkgs.cni-plugins}/bin"
      conf_dir = "${pkgs.writeTextDir "net.d/10-flannel.conflist" flannel}/net.d"
  '';
  systemd.services.containerd.path = with pkgs; [ zfs ];
}
```

but this is also incompatible with the current approach and would require migration...
