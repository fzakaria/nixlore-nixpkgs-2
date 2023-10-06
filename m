From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTest: fix tests defined with pkgs.nixosTest
Date: Fri, 06 Oct 2023 12:40:59 +0000
Message-ID: <259318.c1750595992@nixpkgs.nixlore.dev>
In-Reply-To: <259318@nixpkgs.nixlore.dev>
References: <259318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259318#issuecomment-1750595992
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails with this error:

```console
error:
       … while checking flake output 'checks'

         at /nix/store/p58d2j0ac7zvja5jl14xzbc19fakjxh2-source/lib.nix:39:17:

           38|               {
           39|                 ${key} = (attrs.${key} or { })
             |                 ^
           40|                   // { ${system} = ret.${key}; };

       … while checking the derivation 'checks.x86_64-linux.adguardhome'

         at /nix/store/sh1qf1x7ndz1a7jmvk11j5h85ba4640p-source/checks/default.nix:2:3:

            1| { pkgs }: {
            2|   adguardhome = pkgs.callPackage ./adguardhome.nix { };
             |   ^
            3|   home-assistant = pkgs.callPackage ./home-assistant.nix { };

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: The option `nodes.machine.nixpkgs.pkgsReadOnly' does not exist. Definition values:
       - In `makeTest: extraConfigurations':
           {
             _type = "override";
             content = true;
             priority = 1000;
           }
```
