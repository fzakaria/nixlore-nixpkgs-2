From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/k3s: `exec: "k3s-server": cannot run executable found relative to current directory` with k3s_1_26
Date: Wed, 29 Mar 2023 16:24:02 +0000
Message-ID: <223766.c1488919844@nixpkgs.nixlore.dev>
In-Reply-To: <223766@nixpkgs.nixlore.dev>
References: <223766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223766#issuecomment-1488919844
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my config:
```nix
{
  services.k3s = {
    enable = true;
    package = pkgs.k3s_1_25;
    role = "server";
    extraFlags = toString [
      "--kubelet-arg=eviction-hard=imagefs.available<1%,nodefs.available<1%"
      "--kubelet-arg=eviction-minimum-reclaim=imagefs.available=1%,nodefs.available=1%"
      "-disable=traefik"
    ];
  };

  # https://github.com/NixOS/nixpkgs/issues/103158
  systemd.services.k3s.after = [ "network-online.service" "firewall.service" ];
  systemd.services.k3s.serviceConfig.KillMode = lib.mkForce "control-group";
}
```
