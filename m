From: "jeaye" <jeaye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Breaking change from 21.05 to 21.11: filesystem topology requirements
Date: Fri, 26 May 2023 06:50:14 +0000
Message-ID: <152615.c1563889630@nixpkgs.nixlore.dev>
In-Reply-To: <152615@nixpkgs.nixlore.dev>
References: <152615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152615#issuecomment-1563889630
X-GitHub-Login: jeaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update for you all here. Previously, @ztzg's solution was working for me, using 21.11. Now that I'm upgrading to 22.11, that snippet fails to build:

```
error: anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/../lib/utils.nix:1:1 called with unexpected argument 'system'

       at /etc/nixos/server/configuration.nix:23:12:

           22|
           23|   utils = (import (modulesPath + "/../lib/utils.nix") pkgs)
             |            ^
           24|     // { inherit fsBefore; };

       … while evaluating the attribute 'value.content'
```

I'm open to good long-term suggestions. Spinning up a new droplet is not going to be feasible, though. Any support would be much appreciated.
