From: "abyxcos" <abyxcos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: add IPv6rs option
Date: Sat, 11 Feb 2023 01:23:38 +0000
Message-ID: <215493.c1426556389@nixpkgs.nixlore.dev>
In-Reply-To: <215493@nixpkgs.nixlore.dev>
References: <215493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215493#issuecomment-1426556389
X-GitHub-Login: abyxcos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All the positive (enable rs) cases worked for me, but I wasn't able to create a situation where rs was disabled. I believe these are the relevant sections of my config.nix, but I can send the whole thing if that would help debugging. 

(The below config *should* disable rs on my setup.)

```
networking.hostName = "router";
networking.useDHCP = false;
networking.bridges.br0.interfaces = [ "enp2s0" "enp3s0" ];
networking.interfaces = {
        enp1s0.useDHCP = true;
        br0.useDHCP = true;
        br0 = {
                ipv4.addresses = [{ address = "10.0.0.1"; prefixLength = 8; }];
                ipv6.addresses = [{ address = "fd:ab:cd::"; prefixLength = 48; }];
        };
};
networking.dhcpcd.extraConfig = ''
        interface enp1s0
                #ipv6rs
                ia_na 1
                ia_pd 1 br0/0
'';
networking.dhcpcd.IPv6rs = false;
```
