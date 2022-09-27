From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimbus: init at 23.2.0
Date: Tue, 27 Sep 2022 17:44:59 +0000
Message-ID: <193216.c1259845405@nixpkgs.nixlore.dev>
In-Reply-To: <193216@nixpkgs.nixlore.dev>
References: <193216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193216#issuecomment-1259845405
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested this using the following `config.nix`:
```nix
{
  services.geth = {
    mainnet = {
      enable = true;
      authrpc = {
        enable = true;
        port = 8551;
        vhosts = ["localhost"];
        jwtsecret = "/etc/geth/jwtsecret";
      };
    };
  };

  services.nimbus-beacon-node = {
    enable = true;
    web3Urls = ["http://localhost:8551"];
    jwtSecret = "/etc/geth/jwtsecret";
    rest.enable = true;
  };

  environment.etc."geth/jwtsecret" = {
    mode = "0444";
    text = "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa";
  };

  services.getty.autologinUser = "root";

  systemd.services.geth-mainnet.serviceConfig.StandardOutput = "journal+console";
  systemd.services.nimbus-beacon-node.serviceConfig.StandardOutput = "journal+console";
}
```
And ran it using:
```sh
nixos-generate -f vm-nogui -c $PWD/config.nix -I nixpkgs=$HOME/work/nixpkgs
```
Which worked without issues.
