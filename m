From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/extra-layouts: avoid all rebuilds
Date: Thu, 18 Nov 2021 15:54:27 +0000
Message-ID: <138207.c972996413@nixpkgs.nixlore.dev>
In-Reply-To: <138207@nixpkgs.nixlore.dev>
References: <138207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138207#issuecomment-972996413
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good question. `services.xserver.xkbDir` sets the `-xkbdir` option of the xserver, but the environment variable should take priority over that. Also, the variable is not tied to Xorg and should works for wayland compositors too.

I think I would try changing the implementation of `xkbDir` to set `XKB_CONFIG_ROOT` with `mkDefault`, so `extraLayouts` can override it. Then xkbvalidate should work with both options, since I've already patched it here.
