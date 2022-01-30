From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager_dmenu: 1.6.0 -> 2.1.0
Date: Sun, 30 Jan 2022 09:56:25 +0000
Message-ID: <157342.c1025108051@nixpkgs.nixlore.dev>
In-Reply-To: <157342@nixpkgs.nixlore.dev>
References: <157342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157342#issuecomment-1025108051
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

packaging looks ok but the software itself might be a bit buggy. trying to change wifi network triggers issues
```
.cache/nixpkgs-review/pr-157342 via ❄️  IMPURE (review-shell) took 20s 
(ins)❯ results/networkmanager_dmenu/bin/networkmanager_dmenu 

(process:927675): XrmOptions-WARNING **: 10:54:21.948: Option: columns is not found.

(process:927675): XrmOptions-WARNING **: 10:54:21.948: Option: width is not found.
Segmentation fault (core dumped)
.cache/nixpkgs-review/pr-157342 via ❄️  IMPURE (review-shell) took 2s 
(ins)❯ results/networkmanager_dmenu/bin/networkmanager_dmenu 

(process:927992): XrmOptions-WARNING **: 10:54:28.573: Option: columns is not found.

(process:927992): XrmOptions-WARNING **: 10:54:28.573: Option: width is not found.
Traceback (most recent call last):
  File "/nix/store/jmrmyxcd6fivh9rc0asxkbw8n006s32c-networkmanager_dmenu-2.0.1/bin/.networkmanager_dmenu-wrapped", line 879, in <module>
    run()
  File "/nix/store/jmrmyxcd6fivh9rc0asxkbw8n006s32c-networkmanager_dmenu-2.0.1/bin/.networkmanager_dmenu-wrapped", line 875, in run
    sel()
  File "/nix/store/jmrmyxcd6fivh9rc0asxkbw8n006s32c-networkmanager_dmenu-2.0.1/bin/.networkmanager_dmenu-wrapped", line 264, in __call__
    self.func(*self.args)
  File "/nix/store/jmrmyxcd6fivh9rc0asxkbw8n006s32c-networkmanager_dmenu-2.0.1/bin/.networkmanager_dmenu-wrapped", line 298, in process_ap
    CLIENT.deactivate_connection_async(nm_ap, None, deactivate_cb, nm_ap)
TypeError: Argument 1 does not allow None as a value
Segmentation fault (core dumped)
```
