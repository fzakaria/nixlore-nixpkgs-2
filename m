From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimUtils.buildVimPlugin: prevent building two times
Date: Wed, 28 Sep 2022 15:56:34 +0000
Message-ID: <192733.c1261119538@nixpkgs.nixlore.dev>
In-Reply-To: <192733@nixpkgs.nixlore.dev>
References: <192733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192733#issuecomment-1261119538
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven't understood why it was building twice despite your detailed explanation (sry I am dumb :'( ) ? dont we use only the resulting plugin ?

Adding an attribute with `overrideAttrs` makes it be passed to the derivation builder hence creating o new derivation. On the other hand adding a new attribute with `//` doesn't change[^1] the attributes passed to the builder. Like `meta` attributes, some attributes are not passed to the builder.

When using `overrideAttrs`, the final derivation (the one with `rtp` environment variable in its build environment) has a dependency on its previous version (the one without `rtp` environment variable). Dependencies are built before the current derivation even if the derivation doesn't utilize them in its builder.

In the end the plugins are being built twice, producing identical outputs. This would probably not happen with content-addressable Nix.

[^1]: this is true for derivations created with `stdenv.mkDerivation`

> What initial problem did you have, is that the interaction of a plugin with tmux ? is there some test that could have caught the issue ?

I am not sure if you addressed me in here. In case you did;
- I initially realized a vim plugin that is not cached by Hydra was building twice. After investigating I realized that this was the case for all plugins.
- I mentioned tmux because tmux plugins also have `rtp` attribute. But it look like it is actually useful and used.
- As for a test, maybe something like `hasPrefix drv.outPath drv.rtp` could be used. `outPath` and `rtp` currently differ but `rtp` should normally have `outPath` prefix.
