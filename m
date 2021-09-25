From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neworking.defaultGateway6 is not stateful across reboots
Date: Sat, 25 Sep 2021 03:56:24 +0000
Message-ID: <138838.c927005603@nixpkgs.nixlore.dev>
In-Reply-To: <138838@nixpkgs.nixlore.dev>
References: <138838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138838#issuecomment-927005603
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
            after = [ "network-pre.target" "systemd-udevd.service" "systemd-sysctl.service" ];
            before = [ "network.target" "shutdown.target" ];
            wants = [ "network.target" ];
            # exclude bridges from the partOf relationship to fix container networking bug #47210
            partOf = map (i: "network-addresses-${i.name}.service") (filter (i: !(hasAttr i.name cfg.bridges)) interfaces);
            conflicts = [ "shutdown.target" ];
            wantedBy = [ "multi-user.target" ] ++ optional hasDefaultGatewaySet "network-online.target";
```
the `++ optional hasDefault...` was added in b1799084147b


if you would like to work on this then clone nixpkgs and follow the instructions here to use the edited module in your config
https://nixos.wiki/wiki/Nixpkgs/Reviewing_changes#Modules
