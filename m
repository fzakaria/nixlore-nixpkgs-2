From: "onnyyonn" <onnyyonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextDNS activate
Date: Mon, 14 Oct 2024 03:08:35 +0000
Message-ID: <225634.c2409859211@nixpkgs.nixlore.dev>
In-Reply-To: <225634@nixpkgs.nixlore.dev>
References: <225634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225634#issuecomment-2409859211
X-GitHub-Login: onnyyonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on @pnelson's suggestion, I have the following in `nextdns.nix`:
```nix
{ config, lib, ... }:

let
  cfg = config.services.myNextDNS;
in {
  options.services.myNextDNS = {
    enable = lib.mkEnableOption "Custom NextDNS configuration";
    
    nextdnsId = lib.mkOption {
      type = lib.types.str;
      description = "NextDNS configuration ID";
    };
  };

  config = lib.mkIf cfg.enable {
    services.resolved = {
      enable = true;
      extraConfig = ''
        [Resolve]
        DNS=45.90.28.0#${cfg.nextdnsId}.dns.nextdns.io
        DNS=2a07:a8c0::#${cfg.nextdnsId}.dns.nextdns.io
        DNS=45.90.30.0#${cfg.nextdnsId}.dns.nextdns.io
        DNS=2a07:a8c1::#${cfg.nextdnsId}.dns.nextdns.io
        DNSOverTLS=yes
      '';
    };
  };
}
```
It can be imported in your configuration with:
```nix
{ config, pkgs, ... }:

{
  imports = [
    ./nextdns.nix
  ];

  services.myNextDNS = {
    enable = true;
    nextdnsId = "xxxxxx"; # Replace with your actual NextDNS ID
  };
}
```
The ID should be treated as a secret, though. That part needs to be changed according to the secret management method you are using.
