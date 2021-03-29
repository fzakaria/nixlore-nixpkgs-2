From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firewall: move rpfilter to mangle.PREROUTING to fix conntrack
Date: Mon, 29 Mar 2021 19:10:58 +0000
Message-ID: <110197.c809639023@nixpkgs.nixlore.dev>
In-Reply-To: <110197@nixpkgs.nixlore.dev>
References: <110197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110197#issuecomment-809639023
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

successfully tested with [module overlay](https://discourse.nixos.org/t/5282/5)

before patch, with `networking.firewall.checkReversePath = true;` (default config)
```
# drop the new rules
iptables -t mangle -D PREROUTING -j nixos-fw-rpfilter
iptables -t mangle -F nixos-fw-rpfilter
iptables -t mangle -X nixos-fw-rpfilter

nixos-rebuild switch

# table mangle
iptables -t mangle -L | grep rpfilter

# table raw
iptables -t raw -L | grep rpfilter
nixos-fw-rpfilter  all  --  anywhere             anywhere            
Chain nixos-fw-rpfilter (1 references)
RETURN     all  --  anywhere             anywhere             rpfilter validmark

```
add patch in [module overlay](https://discourse.nixos.org/t/5282/5)
```
mkdir -p /etc/nixos/extra-modules/networking
cd /etc/nixos/extra-modules/networking
# https://github.com/NixOS/nixpkgs/pull/110197
wget https://github.com/NixOS/nixpkgs/raw/15e75e8ff564ae8e6b8349b537098c0c80fed0d9/nixos/modules/services/networking/firewall.nix
wget https://github.com/NixOS/nixpkgs/raw/master/nixos/modules/services/networking/helpers.nix
cd /etc/nixos/extra-modules
# https://github.com/Infinisil/system/pull/4
wget https://github.com/Infinisil/system/raw/838b30ea319e0334bd542048dd3a9a8554c6e843/config/new-modules/default.nix
```
/etc/nixos/configuration.nix
```nix
{
  imports = [
      ./hardware-configuration.nix
      ./extra-modules # module overlays: https://discourse.nixos.org/t/5282
    ];
}
```
/etc/nixos/extra-modules/default.nix
```nix
{
  ignorePaths = [
    "networking/helpers.nix"
  ];
}
```
/etc/nixos/extra-modules/networking/firewall.nix
```nix
{
  disabledModules = [ "services/networking/firewall.nix" ]; # FIXME only needed in module overlay
  ###### interface
```
after patch
```
# drop the old rules
iptables -t raw -D PREROUTING -j nixos-fw-rpfilter
iptables -t raw -F nixos-fw-rpfilter
iptables -t raw -X nixos-fw-rpfilter

nixos-rebuild switch

# table mangle
iptables -t mangle -L | grep rpfilter
nixos-fw-rpfilter  all  --  anywhere             anywhere            
Chain nixos-fw-rpfilter (1 references)
RETURN     all  --  anywhere             anywhere             rpfilter validmark

# table raw
iptables -t raw -L | grep rpfilter
```
as expected:

> make `conntrack` work: `rpfilter` must be in the `mangle` table, after the `conntrack` stage
