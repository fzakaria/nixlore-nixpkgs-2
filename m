From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wootility: 3.5.12 -> 4.4.5
Date: Thu, 28 Jul 2022 18:57:08 +0000
Message-ID: <178119.c1198519645@nixpkgs.nixlore.dev>
In-Reply-To: <178119@nixpkgs.nixlore.dev>
References: <178119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178119#issuecomment-1198519645
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just got a my Wooting 60HE and am very interested in this PR but my nix foo is still lacking to be able to review the changes.

I've tried testing the changes like so:

```
# configuration.nix

{ config, lib, pkgs, ... }:
{
  imports = [
    # ...
    (import "${fetchTarball "https://github.com/davidtwco/nixpkgs/archive/wootility-4.4.5.tar.gz"}/nixos/modules/hardware/wooting.nix")
  ];

  disabledModules = [ "hardware/wooting.nix" ];

  hardware,wooting.enable = true;

  # ...
}
```

Doing a `sudo nixos-rebuild switch` results in the following output though:

```
building Nix...
building the system configuration...
error: A definition for option `services.udev.packages.[definition 1-entry 2]' is not of type `path'. Definition values:
       - In `/etc/nixos/configuration.nix': [ ]
```

Am I doing it wrong or is there a bug in the PR?

P.S.: The newest version of Wootility is 4.4.9 by now.
