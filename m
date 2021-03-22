From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plasma: use upstream xsession/wayland files
Date: Mon, 22 Mar 2021 23:34:33 +0000
Message-ID: <100057.c804466328@nixpkgs.nixlore.dev>
In-Reply-To: <100057@nixpkgs.nixlore.dev>
References: <100057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100057#issuecomment-804466328
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @peterhoeg which one-liner?

I have updated the PR's first post with all the details, but basically you just need to point sddm at the directory with the wayland sessions:

``` nix
services.xserver.displayManager.sddm.settings.Wayland.SessionDir =
  "${pkgs.plasma5Packages.plasma-workspace}/share/wayland-sessions";
```

> And you didn't hit anything not working without #116549?

The pager doesn't show icons for the running applications but otherwise no, not
really. It's not possible for me to use as a daily driver though until I sort out the
custom keyboard mappings, but that's not Plasma's fault.
