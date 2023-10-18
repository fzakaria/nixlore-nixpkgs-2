From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/network-interfaces-systemd: support and require defaultGateway.interface
Date: Wed, 18 Oct 2023 16:45:38 +0000
Message-ID: <258695.c1768949377@nixpkgs.nixlore.dev>
In-Reply-To: <258695@nixpkgs.nixlore.dev>
References: <258695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258695#issuecomment-1768949377
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are getting the error "networking.defaultGateway.interface is not optional when using networkd", this means that **when** you use `networking.defaultGateway`, you must also provide the `interface` sub-option. You should only see this error if your config or another module is configuring `networking.defaultGateway`.

Can you check the `networking.defaultGateway` definitions in your config to see where it's coming from?
```
nix eval /etc/nixos#nixosConfigurations.<system>.options.networking.defaultGateway.definitionsWithLocations
```
