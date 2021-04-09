From: "wigust" <wigust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dhcpd: make hard-coded options configurable
Date: Fri, 09 Apr 2021 20:21:27 +0000
Message-ID: <118224.c816950758@nixpkgs.nixlore.dev>
In-Reply-To: <118224@nixpkgs.nixlore.dev>
References: <118224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118224#issuecomment-816950758
X-GitHub-Login: wigust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bb2020 
> Is specifying those values in `extraConfig` also a solution?

I didn't check this, but it's not IMHO.  If I understand correctly, you asking about duplicating settings by adding them in `extraConfig`. It will definitely lead to a not looking clear and misleading configuration file. E.g. if I specify same settings as in the default configuration but with different values via `extraConfig`, then some months later another person will take a look on the DHCP configuration file output without looking on Nix configuration, how would he know which values are active without reading a dhcpd.conf manual or testing this?
