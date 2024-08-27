From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: espanso-wayland: service start failure
Date: Tue, 27 Aug 2024 20:21:11 +0000
Message-ID: <249364.c2313438507@nixpkgs.nixlore.dev>
In-Reply-To: <249364@nixpkgs.nixlore.dev>
References: <249364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249364#issuecomment-2313438507
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's right, thanks for refreshing my memory. (BTW your technical writing is excellent -- very approachable and readable! In spite of your humility, I think you understand this much better than me.)

https://github.com/NixOS/nixpkgs/pull/328890#issuecomment-2265028930

> That said, I'm using Linux only occasionally

Just out of curiosity, looks like you may be primarily on darwin? (guessing -- one of your popular repos appears to be for Hammerspoon). One of my few NixOS machines that uses a graphical desktop is my dual-boot Asahi Macbook, on which I'm primarily running macOS -- reluctance to close down all my open tabs and windows to reboot into NixOS has definitely slowed my participation here.

A few things I'll tinker on:
- Quickly refreshing my memory on the espanso codebase, does `espanso service start --unmanaged` do much more than fork off `espanso daemon`?
- If not, perhaps running `espanso daemon` directly might avoid the fork and keep the capabilities?
    - Both nixos and HM modules are running daemon directly:
        - https://github.com/nix-community/home-manager/blob/c2cd2a52e02f1dfa1c88f95abeb89298d46023be/modules/services/espanso.nix#L24
        - https://github.com/NixOS/nixpkgs/blob/58bd90220bca8cbf4925b7deff7a0dd8d428b707/nixos/modules/services/desktops/espanso.nix#L22

Alternatively, maybe a PR to espanso to drop capabilities post-fork (instead of pre-fork) could be considered?
