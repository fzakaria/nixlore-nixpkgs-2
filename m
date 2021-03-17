From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Wed, 17 Mar 2021 17:10:56 +0000
Message-ID: <108414.c801257823@nixpkgs.nixlore.dev>
In-Reply-To: <108414@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#issuecomment-801257823
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made all the collision handling to be per Shell version instead of global:

```json
{
  "36": {
    "applications-menu": [
      "apps-menu@gnome-shell-extensions.gcampax.github.com",
      "Applications_Menu@rmy.pobox.com"
    ],
    "lock-keys": [
      "lockkeys@vaina.lt",
      "lockkeys@fawtytoo"
    ],
    "noannoyance": [
      "noannoyance@sindex.com",
      "noannoyance@daase.net"
    ],
    "transparent-window": [
      "transparent-window@pbxqdown.github.com",
      "transparentwindows.mdirshad07"
    ],
    "floating-dock": [
      "floatingDock@sun.wxg@gmail.com",
      "floating-dock@nandoferreira_prof@hotmail.com"
    ],
    "remove-app-menu": [
      "RemoveAppMenu@pemmoura.com",
      "RemoveAppMenu@Dragon8oy.com"
    ],
    "wireguard-indicator": [
      "wireguard-indicator@gregos.me",
      "wireguard-indicator@atareao.es"
    ],
    "big-sur-status-area": [
      "bigSur-StatusArea@korpsvart",
      "BigSurStatusArea@korpsvart"
    ]
  },
  "38": {
    "applications-menu": [
      "apps-menu@gnome-shell-extensions.gcampax.github.com",
      "Applications_Menu@rmy.pobox.com"
    ],
    "workspace-indicator": [
      "workspace-indicator@gnome-shell-extensions.gcampax.github.com",
      "horizontal-workspace-indicator@tty2.io"
    ],
    "lock-keys": [
      "lockkeys@vaina.lt",
      "lockkeys@fawtytoo"
    ],
    "transparent-window": [
      "transparent-window@pbxqdown.github.com",
      "transparentwindows.mdirshad07"
    ],
    "floating-dock": [
      "floatingDock@sun.wxg@gmail.com",
      "floating-dock@nandoferreira_prof@hotmail.com"
    ]
  }
}
```

As you can see, there are far less collisions, and most of them actually are different extensions with the same name. Resolution is done through a manually-maintained mapping (the `extensionRenames` field in the `default.nix`). The code is still a bit buggy though, and I don't really know why (try building `lock-keys` and `lock-keys-2`).

I'd really like to test the search with all of these, but I couldn't manage to point `nix search` to use a local `nixpkgs` checkout.
