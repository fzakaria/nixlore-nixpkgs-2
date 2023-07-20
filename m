From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: support netdev MAC addresses
Date: Thu, 20 Jul 2023 06:49:36 +0000
Message-ID: <241365.c1643367614@nixpkgs.nixlore.dev>
In-Reply-To: <241365@nixpkgs.nixlore.dev>
References: <241365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241365#issuecomment-1643367614
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason it started rejecting my configiration:

```nix
  systemd.network.netdevs."30-br0" = {
    netdevConfig.Name = "br0";
    netdevConfig.Kind = "bridge";
    netdevConfig.MACAddress = "B0:B0:B0:B0:B0:B0";
  };
```

```
$ nix build --no-link -f nixos system -j4 --keep-going
trace: Systemd Netdev field `MACAddress` must be a valid MAC address or the special value `none`.
trace: Systemd Netdev field `MACAddress` must be a valid MAC address or the special value `none`.
error:
       … while calling the 'head' builtin

         at /home/slyfox/dev/git/nixpkgs/lib/attrsets.nix:820:11:

          819|         || pred here (elemAt values 1) (head values) then
          820|           head values
             |           ^
          821|         else

       … while evaluating the attribute 'value'

         at /home/slyfox/dev/git/nixpkgs/lib/modules.nix:768:9:

          767|     in warnDeprecation opt //
          768|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          769|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: A definition for option `systemd.network.netdevs."30-br0".netdevConfig' is not of type `attribute set of (systemd option)'. Definition values:
       - In `/etc/nixos/netaddr.nix':
           {
             Kind = "bridge";
             MACAddress = "B0:B0:B0:B0:B0:B0";
             Name = "br0";
           }
```
