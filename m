From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plasma: use upstream xsession/wayland files
Date: Wed, 17 Mar 2021 13:49:15 +0000
Message-ID: <100057.c801095573@nixpkgs.nixlore.dev>
In-Reply-To: <100057@nixpkgs.nixlore.dev>
References: <100057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100057#issuecomment-801095573
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally I got things to work.

> Input method doesn't work.

It can be fixed by manually set `QT_IM_MODULE`. All `environment.variables` are not set in wayland session, since `/etc/profile` is not respected.
Isn't start script running in a login shell? Do we need to manually source it [here](https://github.com/NixOS/nixpkgs/pull/100057/files#diff-03fbf9f534327a96ff2a6a1b6b3aa40a397d3dd9cac950f5af0ed500316b7512L100)?

> services.xserver.dpi is ignored. Not sure if this is intended. Is there any replacement option for wayland?

Setting `forceFontDPIWayland=144` under `[General]` section in `~/.config/kcmfonts` fixes it. `startplasma-wayland` will read this value and set `QT_WAYLAND_FORCE_DPI` for all programs (See [code](https://github.com/KDE/plasma-workspace/blob/62842ac6fd5571394e38360b345a7ad3a1187273/startkde/startplasma-wayland.cpp#L34-L38)). 

@pasqui23 
> try with pipewire enabled for the screenshot issue

It's fixed by #116549 without `pipewire`.
