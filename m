From: "b-m-f" <b-m-f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails due to wg-quick
Date: Mon, 04 Dec 2023 19:45:18 +0000
Message-ID: <228055.c1839361647@nixpkgs.nixlore.dev>
In-Reply-To: <228055@nixpkgs.nixlore.dev>
References: <228055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228055#issuecomment-1839361647
X-GitHub-Login: b-m-f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately not. But this is what the WireGuard configuration looks like.

```
{config, pkgs, ... }:
{
  networking.firewall = {
    allowedUDPPorts = [ 10000 ];
  };
  age.secrets.wireguard = {
    file = ./secrets/wireguard.age;
  };

  networking.wg-quick.interfaces = {
    wg0 = {
      configFile = config.age.secrets.wireguard.path;
      autostart = true;
    }; 
  };
  system.activationScripts = {
   fix-wireguard-activation = ''
   ${pkgs.iproute2}/bin/ip link del wg0
   '';
  };

}

```

Maybe it has something to do with the config being included as an **agenix** secret.

Posting this I just realized it could be the `autostart` just restarting the interface?
