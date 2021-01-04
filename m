From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wake-On-Lan won't work, after poweroff
Date: Mon, 04 Jan 2021 07:40:09 +0000
Message-ID: <91352.c753812176@nixpkgs.nixlore.dev>
In-Reply-To: <91352@nixpkgs.nixlore.dev>
References: <91352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91352#issuecomment-753812176
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the ethtool command is there btw, that means later network initialisation resets it or the command happens too soon (before interface renaming?), there might be traces in journalctl.


At that point it'll probably be really simpler to define a service like I currently do (note this only does boot, not return from suspend):
```
  # The services doesn't actually work atm, define an additional service
  # see https://github.com/NixOS/nixpkgs/issues/91352
  systemd.services.wakeonlan = {
    description = "Reenable wake on lan every boot";
    after = [ "network.target" ];
    serviceConfig = {
      Type = "simple";
      RemainAfterExit = "true";
      ExecStart = "${pkgs.ethtool}/sbin/ethtool -s enp3s0 wol g";
    };
    wantedBy = [ "default.target" ];
  };
```
