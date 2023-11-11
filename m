From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Transmission service fails to start inside a container
Date: Sat, 11 Nov 2023 13:54:56 +0000
Message-ID: <258793.c1806823663@nixpkgs.nixlore.dev>
In-Reply-To: <258793@nixpkgs.nixlore.dev>
References: <258793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258793#issuecomment-1806823663
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that `/run` is listed in `BindReadOnlyPaths`: https://github.com/NixOS/nixpkgs/blob/e434c7622cc94665605b04221dff34203661a9a8/nixos/modules/services/torrent/transmission.nix#L327

Which got introduced in https://github.com/NixOS/nixpkgs/commit/c48faf07f44e73f7e7da9d28031118262bad231b to fix #98904. The original problem was that `/run/systemd/resolve/stub-resolv.conf` was not in the chroot. I'd say mounting all of `/run` as read-only is going too far, so a better fix would be to just mount `/run/systemd` and _only if_ `services.resolved.enable` is true.  It also seems weird to have this logic be part of Transmission, but whatever.

So a workaround is:

```nix
systemd.services.transmission.serviceConfig.BindReadOnlyPaths = lib.mkForce [ builtins.storeDir "/etc" ];
```

(And I'm not sure why this wasn't a problem for 3 years)
