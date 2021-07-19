From: "namcsi" <namcsi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config produces network configuration that times out when interface is removed
Date: Mon, 19 Jul 2021 13:30:04 +0000
Message-ID: <107908.c882549381@nixpkgs.nixlore.dev>
In-Reply-To: <107908@nixpkgs.nixlore.dev>
References: <107908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107908#issuecomment-882549381
X-GitHub-Login: namcsi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, for anyone looking for a quick solution to the annoying timeout on boot when ethernet adapter is unplugged, you could just use network manager instead of configuring your interface in configuration.nix:
enable network manager
`networking.networkmanager.enable = true;`
and comment out/delete
`networking.interfaces.enp0s20f0u1.useDHCP = true`
(enp0s2ofou1 being the network interface name assigned to my ethernet adapter)
This stopped the 90 sec time out on boot for me.
