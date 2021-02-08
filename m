From: "gshipunov" <gshipunov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evolution, epiphany: Webkitgtk bubblewrapper crashes when LD_LIBRARY path points into /run/current-system/** (the case on a pipewire system with jack emulation)
Date: Mon, 08 Feb 2021 18:37:17 +0000
Message-ID: <110468.c775355782@nixpkgs.nixlore.dev>
In-Reply-To: <110468@nixpkgs.nixlore.dev>
References: <110468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110468#issuecomment-775355782
X-GitHub-Login: gshipunov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can others reproduce this?

Run into the same issue, nixos-unstable `536fe36e23ab0fc8b7f35c24603422eee9fc17a2`. The peculiarity is the fact that I'm not explicitly enabling pipewire and/or jack.

`pactl info`:
```
Server String: /run/user/1000/pulse/native
Library Protocol Version: 34
Server Protocol Version: 34
Is Local: yes
Client Index: 4
Tile Size: 65472
User Name: grigory
Host Name: dishwasher
Server Name: pulseaudio
Server Version: 14.2-rebootstrapped
```

When running evolution (or epiphany) from the terminal `bwrap` suggests enabling non-privileged user namespaces:
`$ evolution`:
```
bwrap: No permissions to creating new namespace, likely because the kernel does not allow non-privileged user namespaces. On e.g. debian this can be enabled with 'sysctl kernel.unprivileged_userns_clone=1'.
```

Doing exactly as it suggests fixes evolution.

If anyone has any idea how to debug that, feel free to provide instructions
