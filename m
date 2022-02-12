From: "ztzg" <ztzg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Breaking change from 21.05 to 21.11: filesystem topology requirements
Date: Sat, 12 Feb 2022 13:26:20 +0000
Message-ID: <152615.c1037225665@nixpkgs.nixlore.dev>
In-Reply-To: <152615@nixpkgs.nixlore.dev>
References: <152615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152615#issuecomment-1037225665
X-GitHub-Login: ztzg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Greetings, all,

I was experiencing the same issue, and worked around it with the following (ugly!) override—which restores the `fsBefore` utility to the version in use in 21.05:
``` nix
{ pkgs, lib, modulesPath, ... }:
let
  # Use older version of fsBefore, as this commit:
  #
  #     commit b07602a604d6d5db3b1ff85d1c3c008ad25245fa
  #     Author: jakobrs <jakobrs100@gmail.com>
  #     Date:   Thu May 21 09:10:47 2020 +0200
  #
  #         nixos/lib, nixos/filesystems: Make fsBefore more stable, and add `depends` option
  #
  # causes issue https://github.com/NixOS/nixpkgs/issues/152615:
  #
  #     Breaking change from 21.05 to 21.11: filesystem topology
  #     requirements
  #
  #     Failed assertions:
  #     - The ‘fileSystems’ option can't be topologically sorted:
  #       mountpoint dependency path / -> /old-root loops to /
  fsBefore = a: b:
    a.mountPoint == b.device
    || lib.hasPrefix "${a.mountPoint}${lib.optionalString (!(lib.hasSuffix "/" a.mountPoint)) "/"}" b.mountPoint;

  utils = (import (modulesPath + "/../lib/utils.nix") pkgs)
    // { inherit fsBefore; };

  utilsOverrideMod = {
    _module.args = {
      utils = lib.mkForce utils;
    };
  };

in
{
  imports =
    [
      # ...
      utilsOverrideMod
    ];
}
```
NO WARRANTY OF ANY KIND, EITHER EXPRESSED OR IMPLIED, \[…\]! It worked for me, and did not throw systemd in a loop—so it's just "good enough for that unimportant machine, for the time being."

Cheers, -D
