From: "reyman" <reyman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: initrd-ssh: permissions for key are too open
Date: Wed, 22 Jul 2020 14:44:01 +0000
Message-ID: <91486.c662494919@nixpkgs.nixlore.dev>
In-Reply-To: <91486@nixpkgs.nixlore.dev>
References: <91486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91486#issuecomment-662494919
X-GitHub-Login: reyman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think have the same things here @sorpaas at beginning, starting from live cd i finally found a way.

Using this :
```nix
 boot.initrd.network = {
          enable = true;
          ssh = {
            enable = true;
            port = 2222;
            authorizedKeys = ["<<pubkey()>>"];
            hostKeys = [ /boot/host_ecdsa_key ];
            };
        };
```
- `ssh-keygen -t ecdsa -N "" -f host_ecdsa_key`
- `cp host_ecdsa_key /mnt/boot`
- `nixos-install`
=> **OK**
