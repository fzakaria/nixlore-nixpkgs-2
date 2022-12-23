From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayfire: 0.7.2 -> 0.7.4
Date: Fri, 23 Dec 2022 16:13:42 +0000
Message-ID: <203754.c1364085548@nixpkgs.nixlore.dev>
In-Reply-To: <203754@nixpkgs.nixlore.dev>
References: <203754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203754#issuecomment-1364085548
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `wcm` fails to build. Maybe it's missing `wlroots`?

```
error: builder for '/nix/store/yzcl3naa2iv5h3ws0p8n8vsq7lgkxrcg-wcm-0.7.0.drv' failed with exit code 1;
       last 10 log lines:
       > Run-time dependency wayfire found: NO
       >
       > meson.build:6:0: ERROR: Dependency lookup for wayfire with method 'pkgconfig' failed: Could not generate cargs for wayfire:
       > Package wlroots was not found in the pkg-config search path.
       > Perhaps you should add the directory containing `wlroots.pc'
       > to the PKG_CONFIG_PATH environment variable
       > Package 'wlroots', required by 'wayfire', not found
       >
       >
       > A full log can be found at /build/wcm-0.7.0/build/meson-logs/meson-log.txt
       For full logs, run 'nix log /nix/store/yzcl3naa2iv5h3ws0p8n8vsq7lgkxrcg-wcm-0.7.0.drv'.
error: 1 dependencies of derivation '/nix/store/kr7lymvy7qpcvdxl95gqwna1ld4xdqyd-wcm-0.7.0-wrapped.drv' failed to build
error: 2 dependencies of derivation '/nix/store/f39vh28mgcdngjmjrkifph53q97rx0g8-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/203754

2 packages failed to build:
wayfireApplications-unwrapped.wcm wcm

4 packages built:
wayfire wayfirePlugins.wayfire wayfirePlugins.wf-shell wayfireApplications-unwrapped.wlroots

error: build log of '/nix/store/b8xfl0nr61y95z2g05jv6kinlyafw26k-wlroots-0.15.1.drv' is not available
error: build log of '/nix/store/kr7lymvy7qpcvdxl95gqwna1ld4xdqyd-wcm-0.7.0-wrapped.drv' is not available
error: build log of '/nix/store/8ckcnkbddilq5z0hrpnmnpalvywcrl5n-wcm-0.7.0-wrapped' is not available
$ /nix/store/81yi66w1q1spb27vp7blwbgb5myhwgjw-nix-2.11.0/bin/nix-shell /home/wucke13/.cache/nixpkgs-review/pr-203754-1/shell.nix
```
