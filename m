From: "max-baz" <max-baz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wluma: 4.0.0 -> 4.1.0
Date: Mon, 07 Feb 2022 21:59:32 +0000
Message-ID: <156112.c1031973946@nixpkgs.nixlore.dev>
In-Reply-To: <156112@nixpkgs.nixlore.dev>
References: <156112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156112#issuecomment-1031973946
X-GitHub-Login: max-baz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Guys FYI in 4.1.2 I followed what Alpine's packager has done and started linking against system Vulkan and Wayland. 

This means that instead of using Rust implementations, the app will use "original" implementations from system libraries (less bugs, hopefully?).

Both Vulkan and Wayland are technically optional for wluma (app should work fine if you just use `capturer=none` in config), so here's how that is handled:

- For Vulkan you add a dependency for ICD loader, but it's up to user to actually install a specific Vulkan driver if they want to use `capturer=wlroots`
- For Wayland the code should be able to dynamically load the library only if `capturer=wlroots` is used, so again it's up to user to install the dependency if they need that functionality.

For Arch pkg I simply made these dependencies [optional](https://github.com/maximbaz/pkgbuilds/commit/176aea8165a8a6877e9a3748665f51aaff4a4a87#diff-6d88240e8b20e8fadd7de07616213ca88cafe36dccc12c4548babee773eab36e) (they weren't really required before, as Rust impl was used).

See what's best for Nix, and do let me know if you discover any issues, I'll do my best to help out 😉
