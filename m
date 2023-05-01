From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: neovim-nightly (darwin)
Date: Mon, 01 May 2023 12:24:12 +0000
Message-ID: <229275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229275
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. The [neovim-nightly-overlay build currently fails on MacOS](https://github.com/nix-community/neovim-nightly-overlay/actions/runs/4849755411/jobs/8642035984). This will eventually reach neovim-unwrapped if the cause is not fixed.

### Build log

https://github.com/nix-community/neovim-nightly-overlay/actions/runs/4849755411/jobs/8642035984

### Additional context

The cause is that [lpeg](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=lpeg) is now included as a library in Neovim: https://github.com/neovim/neovim/pull/23216.
See also https://github.com/neovim/neovim/issues/23395 for more context.
The implemented workaround in Neovim works for Linux, but not for Darwin, because [bundle libraries cannot be linked with static linker flags](https://stackoverflow.com/questions/2339679/what-are-the-differences-between-so-and-dylib-on-macos/2339910#2339910) like `-llpeg`.

I have reached out to Roberto Ierusalimschy (the maintainer of lpeg) about adding support for building lpeg as a shared library.

In the meantime, it might make sense to apply a patch to the [lpeg package](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/lua-modules/generated-packages.nix#L876).

### Notify maintainers

@teto @figsoda

---
GitHub: https://github.com/NixOS/nixpkgs/issues/229275
