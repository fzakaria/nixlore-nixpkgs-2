From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mdns support for nss does not work when networkd is enabled
Date: Thu, 16 Mar 2023 10:21:21 +0000
Message-ID: <98050.c1471678276@nixpkgs.nixlore.dev>
In-Reply-To: <98050@nixpkgs.nixlore.dev>
References: <98050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98050#issuecomment-1471678276
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those still searching, this is what worked for me using NetworkManager:

```nix
# use resolved for hostname resolution
services.resolved.enable = true;

# enable mdns resolution for resolved on all connections
# see https://man.archlinux.org/man/NetworkManager.conf.5#CONNECTION_SECTION
networking.networkmanager.connectionConfig."connection.mdns" = 2;

# still required (at least mdns resolution didn't work for me without)
services.avahi.enable = true;
# nssmdns is NOT needed, since resolved will do the resolution, not the avahi nss module
# services.avahi.nssmdns = true;
```
