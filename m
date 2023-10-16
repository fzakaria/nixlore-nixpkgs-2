From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problems with tailscale and MagicDNS
Date: Mon, 16 Oct 2023 07:46:57 +0000
Message-ID: <247377.c1763912888@nixpkgs.nixlore.dev>
In-Reply-To: <247377@nixpkgs.nixlore.dev>
References: <247377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247377#issuecomment-1763912888
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone stumbling upon this issue, I strongly recommend reading ["The Sisyphean Task Of DNS Client Config on Linux" (Tailscale blog)](https://tailscale.com/blog/sisyphean-dns-client-linux/) before configuring anything.

I have since switched to systemd-resolved, but in the past I configured NetworkManager's dnsmasq to use Tailscale:

```nix
{ config, lib, ... }:
let
  tailnetName = builtins.throw "TODO: Add the name of your tailnet, here. Should look like 'example.ts.net'";
  tailscaleDns = "100.100.100.100";
in {
  environment.etc."NetworkManager/dnsmasq.d/${tailnetName}.conf" = lib.mkIf (config.networking.networkmanager.dns == "dnsmasq") {
    text = ''
      server=/${tailnetName}/${tailscaleDns}
      server=${tailscaleDns}@${config.services.tailscale.interfaceName}
    '';
  };
}
```
