From: "sir4ur0n" <sir4ur0n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zsa: init at unstable-2020-12-16
Date: Thu, 17 Dec 2020 00:02:53 +0000
Message-ID: <91203.c747113731@nixpkgs.nixlore.dev>
In-Reply-To: <91203@nixpkgs.nixlore.dev>
References: <91203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91203#issuecomment-747113731
X-GitHub-Login: sir4ur0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @davidak 

Thank you for this PR!
As a new owner of the ZSA Moonlander I am looking for a way to flash using Wally and use the Chrome connector. It doesn't work by default and I somehow found this PR.

1) How am I supposed to test this PR please? I tried:
* clone Nixpkgs repo (and checkout the same commit my NixOS is currently on)
* add your repo and cherry pick your commit 8a894fe9d0015f24841644a4fa97498ff9f8dd82
* add `hardware.keyboard.zsa.enable = true;` to my `configuration.nix`
* run `export NIX_PATH=nixpkgs=/path/to/my/clone/nixpkgs`
* run `sudo nixos-rebuild switch`
But I get this error:
```
error: The option `hardware.keyboard' does not exist. Definition values:
- In `/etc/nixos/configuration.nix':
    {
      zsa = {
        enable = true;
      };
    }
(use '--show-trace' to show detailed location information)
building Nix...
error: The option `hardware.keyboard' does not exist. Definition values:
- In `/etc/nixos/configuration.nix':
    {
      zsa = {
        enable = true;
      };
    }
(use '--show-trace' to show detailed location information)
building the system configuration...
error: The option `hardware.keyboard' does not exist. Definition values:
- In `/etc/nixos/configuration.nix':
    {
      zsa = {
        enable = true;
      };
    }
(use '--show-trace' to show detailed location information)
```

I have checked and the cherry-pick worked well (all files and modifications are there)m I guess I have done something else wrong but can't figure out what.

2) Would you mind updating the zsa/moonlander Git commit+hash please (and probably also the option description for improved discoverability for future users)? The one currently targeted doesn't support Moonlander udev rules.

Thank you!
