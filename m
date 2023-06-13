From: "PatrickShaw" <PatrickShaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop is broken on Wayland
Date: Tue, 13 Jun 2023 14:18:21 +0000
Message-ID: <222043.c1589411268@nixpkgs.nixlore.dev>
In-Reply-To: <222043@nixpkgs.nixlore.dev>
References: <222043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222043#issuecomment-1589411268
X-GitHub-Login: PatrickShaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just adding a data point. Having Wayland disabled actually caused more bugs for me.

Re-enabling Wayland via @Corristo 's overlay helped fix my compositor crashing whenever I clicked on certain UI like "preferences" in the "file" menu.

Currently running:
- [hyprland - rev df98db50924c05f0bd7a8c95cdab5d4ece13a1f1](https://github.com/hyprwm/Hyprland/tree/df98db50924c05f0bd7a8c95cdab5d4ece13a1f1) with `nvidiaPatches` set to `true`

and have the following env variables set:

```
WLR_NO_HARDWARE_CURSORS=1
WLR_RENDERER=vulkan
GBM_BACKEND=nvidia
LIBVA_DRIVER_NAME=nvidia
__GLX_VENDOR_LIBRARY_NAME=nvidia
```
