From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ethtool can't set options for coalesce or ring sizes
Date: Sat, 30 Nov 2024 02:06:36 +0000
Message-ID: <255759.c2508787658@nixpkgs.nixlore.dev>
In-Reply-To: <255759@nixpkgs.nixlore.dev>
References: <255759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255759#issuecomment-2508787658
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, this is a little better, because usually these ethtool commands bounce the interface, so you want to run ethtool before the NIC really comes up.
```
{ pkgs, ... }:
{
    systemd.services.ethtool-enp3s0f1 = {
    description = "ethtool-enp3s0f1";
    serviceConfig = {
        Type = "oneshot";
        User = "root";
        ExecStart = "${pkgs.ethtool}/bin/ethtool --set-ring enp3s0f1 rx 4096 tx 4096";
    };
    # wantedBy = [ "multi-user.target" ];
    # https://systemd.io/NETWORK_ONLINE/
    wantedBy = [ "network-pre.target" ];
    };
}
```
