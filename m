From: "mmport80" <mmport80@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add a Second Gateway - Networking Configuration
Date: Fri, 07 Oct 2022 08:37:54 +0000
Message-ID: <194893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194893
X-GitHub-Login: mmport80
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

// [NixOS Discourse](https://discourse.nixos.org/t/second-default-gateway/22220) sent me here.

I am following this: https://www.thomas-krenn.com/en/wiki/Two_Default_Gateways_on_One_System

Hope someone can point me in the right direction - either the correct configuration or an imperative working 'hack'.



### Steps to reproduce

If I manually enter the commands, everything works as advertised,

```
# /bin/ip route add  default via 10.101.1.254 dev eno3 table rt2
# /bin/ip route add 10.101.1.0/24 dev eno3 src 10.101.1.3 table rt2
# /bin/ip rule add to 10.10.190.32/18 table rt2
# /bin/ip rule add from 10.10.190.32/18 table rt2
```

The desired configuration:

![image](https://user-images.githubusercontent.com/7381367/194576760-2f0b4744-55ab-428e-8525-8de386ce9a65.png)

However I don't know how to write this in a configuration, this is one (of many) example try:

```
   iproute2 = {
      enable = true;
      rttablesExtraConfig =
        ''1 rt2'';
    };

    interfaces = {
      eno3 = {
        useDHCP = false;
        ipv4.addresses = [{
          address = "10.101.1.3";
          prefixLength = 24;
        }];
        ipv4.routes = [
          {
            address = "10.101.1.0";
            prefixLength = 24;
            options = { table = "rt2"; src = "10.101.1.3"; };
          }
        ];
      };
```

Summary:

- route table rt2 is good
- the second route command above looks good

but..

- the default route is not so good
- and the rules don't seem to work 


## Technical details

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.112-hardened1, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/194893
