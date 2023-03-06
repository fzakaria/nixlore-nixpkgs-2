From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwaku: init at 0.16.0
Date: Mon, 06 Mar 2023 16:05:47 +0000
Message-ID: <193679.c1456415758@nixpkgs.nixlore.dev>
In-Reply-To: <193679@nixpkgs.nixlore.dev>
References: <193679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193679#issuecomment-1456415758
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested this using the following `config.nix`:
```nix
{
  services.nwaku = {
    enable = true;
    tcpPort = 8888;
    protocols = ["store" "relay" "filter" "swap" "lightpush"];
    nodekey = "abcd1234abcd1234abcd1234abcd1234abcd1234abcd1234abcd1234abcd1234";
    nat = "extip:12.34.56.78";
    rest = {
      enable = true;
      admin = true;
      port = 5052;
    };
    dnsDiscovery = {
      enable = true;
      url = "enrtree://AOGECG2SPND25EEFMAJ5WF3KSGJNSGV356DSTL2YVLLZWIV6SAYBM@prod.nodes.status.im";
    };
    storeMessage = {
      retentionPolicy = "time:${toString (7*24*60*60)}"; # 7 days
    };
  };

  services.getty.autologinUser = "root";
  systemd.services.nwaku.serviceConfig.StandardOutput = "journal+console";
}
```
And ran it using:
```
nixos-generate -f vm-nogui -c $PWD/config.nix -I nixpkgs=$HOME/work/nixpkgs
```
Which worked without issues.
