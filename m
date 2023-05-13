From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Osmocom: network in the box
Date: Sat, 13 May 2023 15:58:39 +0000
Message-ID: <227131.c1546698553@nixpkgs.nixlore.dev>
In-Reply-To: <227131@nixpkgs.nixlore.dev>
References: <227131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227131#issuecomment-1546698553
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm very interesting:
grepping through nixpkgs it's only defined once:
```
rg libosmo-netif                           
pkgs/top-level/all-packages.nix
22009:  libosmo-netif = callPackage ../servers/osmocom/libosmo-netif { };

pkgs/servers/osmocom/osmo-hnbgw/default.nix
8:, libosmo-netif
43:    libosmo-netif

pkgs/servers/osmocom/osmo-msc/default.nix
9:, libosmo-netif
45:    libosmo-netif

pkgs/servers/osmocom/osmo-bsc/default.nix
8:, libosmo-netif
41:    libosmo-netif

pkgs/servers/osmocom/osmo-iuh/default.nix
8:, libosmo-netif
48:    libosmo-netif

pkgs/servers/osmocom/libosmo-sccp/default.nix
8:, libosmo-netif
36:    libosmo-netif

pkgs/servers/osmocom/osmo-bts/default.nix
8:, libosmo-netif
39:    libosmo-netif

pkgs/servers/osmocom/osmo-hnodeb/default.nix
10:, libosmo-netif
45:    libosmo-netif

pkgs/servers/osmocom/osmo-mgw/default.nix
7:, libosmo-netif
38:    libosmo-netif

pkgs/servers/osmocom/osmo-sgsn/default.nix
8:, libosmo-netif
42:    libosmo-netif

pkgs/servers/osmocom/libosmo-netif/default.nix
11:  pname = "libosmo-netif";
16:    repo = "libosmo-netif";
39:    homepage = "https://osmocom.org/projects/libosmo-netif/wiki";
```
but for me it throws the same error when running `nixpkgs-review pr 227131` but `nix-build -A libosmo-netif` works fine and ofborg build also seems to have worked.
