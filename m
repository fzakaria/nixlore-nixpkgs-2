From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] wrapGAppsHook: use makeBinaryWrapper
Date: Mon, 14 Mar 2022 20:26:14 +0000
Message-ID: <164163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164163
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WIP to make the GApps wrapper use `makeBinaryWrapper` instead of `makeWrapper`. cc @bergkvist @doronbehar @tfc

The basic motivation is that some applications like thunar are wrapped twice, once by `wrapGAppsHook` and once manually to add support for plugins, and because of the way shell scripts work this results in thunar's argv0 being set to `.thunar-wrapped_`, which is reflected in the X11 class name for all thunar windows. I already mentioned this issue at https://github.com/NixOS/nixpkgs/pull/126248#issuecomment-859896534 and this was one of the motivations for `makeBinaryWrapper` (https://github.com/NixOS/nixpkgs/pull/124556). Making the outer wrapper binary isn't enough to solve this, hence this PR.

This isn't as easy as it sounds for at least two reasons (more may arise!):

1. `makeBinaryWrapper` uses a wrapped GCC and will hence respect `NIX_CFLAGS_COMPILE`, which resulted in an error when trying to build `libreoffice` because a flag in its `NIX_CFLAGS_COMPILE` was for C++ only. I believe the wrapper shouldn't be affected by whatever CFLAGS happen to be set in the calling derivation, so I unset those variables in d399e701aa79815148ce08b41ed7263f122f1d24 (more unsetting may be needed). (I also tried to use `gcc-unwrapped` but got more errors)
2. some programs have both `makeWrapper` and `wrapGAppsHook` in their build inputs, and because setup hooks are propagated, both versions of the wrapping functions are installed and it seems like the binary ones win. This made the build of `minecraft` fail because the binary version doesn't implement `--run`, so I replaced every instance of `--run "cd $foo"` I could find with `--chdir "$foo"` in a4b32633e8c6429d2f2a02f70373d20e5d966ee6 and made `makeWrapper` implement `--chdir` in 2e3ae88a9c830ba18163c778ade179e7cc820cd3. I am not sure how exactly we want to resolve the issue of conflicting versions of wrapper hooks; maybe it's a good thing that all wrappers around a program are of the same "type".

I tried building a few things but I don't have a build farm handy and my server ran out of disk space 😬. Can I request a dedicated hydra jobset for this branch or something? cc @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/pull/164163
base-commit: 413490ab0d00b047e406ce5b34b99f153fb5bf61
