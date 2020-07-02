From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mullvad-vpn: enable iproute2 config
Date: Thu, 02 Jul 2020 09:24:43 +0000
Message-ID: <91929.c652895972@nixpkgs.nixlore.dev>
In-Reply-To: <91929@nixpkgs.nixlore.dev>
References: <91929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91929#issuecomment-652895972
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After discussions on https://github.com/mullvad/mullvadvpn-app/issues/1891 another potential fix would be to patch out writing to `rt_tables` and define the route in nix.
Could be done with adding the route to `networking.iproute2.rttablesExtraConfig` but would still require copying over the config (which is currently always writable). IDK if `networking.interfaces.<name?>.ipv4.routes` would work, I'm not really au fait with networking in NixOS.

This method is easy enough for now & saves maintaining a patch
