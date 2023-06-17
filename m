From: "BenediktBroich" <BenediktBroich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blueprint-compiler: 0.6.0 -> 0.8.1
Date: Sat, 17 Jun 2023 18:10:40 +0000
Message-ID: <238303.c1595821638@nixpkgs.nixlore.dev>
In-Reply-To: <238303@nixpkgs.nixlore.dev>
References: <238303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238303#issuecomment-1595821638
X-GitHub-Login: BenediktBroich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this update will break 2  `(giara textpieces)` of 20 (`bottles bottles-unwrapped denaro dialect dynamic-wallpaper elastic giara gnome-extension-manager gradience halftone health identity imaginer junction raider tangram textpieces video-trimmer whatip`) packages that depend on blueprint-compiler. 

How do i proceed with this? Do i have to patch these packages in this pr?

Notify maintainer:

- [x] giara @dasj19
- [ ] textpieces @zendo
``` 
20 packages updated:
blueprint-compiler (0.6.0 → 0.8.1) bottles bottles-unwrapped denaro dialect dynamic-wallpaper elastic giara gnome-extension-manager gradience halftone health identity imaginer junction raider tangram textpieces video-trimmer whatip

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/bene/.cache/nixpkgs-review/rev-12239f8be59ef127ca04c2a8243555a39bdf271d/build.nix
error: builder for '/nix/store/h065kmrjbs7kjz9sn08i3m76wn4gjlpm-giara-1.0.1.drv' failed with exit code 1;
       last 10 log lines:
       >   26 |        item { custom: profile; }
       >      |                       ^
       >
       > error: Unexpected tokens
       > at ../data/ui/headerbar.blp line 26 column 22:
       >   26 |        item { custom: profile; }
       >      |                     ^
       >
       > 2 errors
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/h065kmrjbs7kjz9sn08i3m76wn4gjlpm-giara-1.0.1.drv'.
error: builder for '/nix/store/lcy9gc3g9mf1y089qg75v3pmxd3zlzvw-textpieces-3.4.0.drv' failed with exit code 1;
       last 10 log lines:
       > at ../resources/ui/CustomToolPage.blp line 43 column 3:
       >   43 |  .TextPiecesToolSettings tool_settings {
       >      |  ^
       >
       > error: Cannot convert 2.5 to integer
       > at ../resources/ui/Editor.blp line 45 column 26:
       >   45 |          margin-bottom: 2.5;
       >      |                         ^
       >
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/lcy9gc3g9mf1y089qg75v3pmxd3zlzvw-textpieces-3.4.0.drv'.
error: 2 dependencies of derivation '/nix/store/b9d57n4nsj2l9yhvb22z9ydm1n2v7516-review-shell.drv' failed to build
2 packages failed to build:
giara textpieces

18 packages built:
blueprint-compiler bottles bottles-unwrapped denaro dialect dynamic-wallpaper elastic gnome-extension-manager gradience halftone health identity imaginer junction raider tangram video-trimmer whatip
```
