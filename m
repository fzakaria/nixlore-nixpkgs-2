From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: remove unnecessary Cargo.lock patches
Date: Thu, 07 Oct 2021 18:29:10 +0000
Message-ID: <140864.r774257087@nixpkgs.nixlore.dev>
In-Reply-To: <140864@nixpkgs.nixlore.dev>
References: <140864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140864#pullrequestreview-774257087
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is a much cleaner approach. All the affected packages build fine, but it looks like there are still some lock patches left:
```
❯ git pr checkout 140864
From github.com:NixOS/nixpkgs
 * [new ref]                 refs/pull/140864/head -> remove-cargo-lock-patch
Switched to branch 'remove-cargo-lock-patch'
❯ fd cargo-lock.patch
pkgs/applications/audio/librespot/cargo-lock.patch
pkgs/applications/audio/netease-music-tui/cargo-lock.patch
pkgs/applications/blockchains/ethabi/add-Cargo-lock.patch
pkgs/applications/misc/joshuto/fix-cargo-lock.patch
pkgs/applications/virtualization/railcar/cargo-lock.patch
pkgs/development/tools/diesel-cli/cargo-lock.patch
pkgs/development/tools/geckodriver/cargo-lock.patch
pkgs/development/tools/misc/itm-tools/cargo-lock.patch
pkgs/games/eidolon/cargo-lock.patch
pkgs/games/shticker-book-unwritten/cargo-lock.patch
pkgs/tools/misc/as-tree/cargo-lock.patch
pkgs/tools/misc/bottom-rs/cargo-lock.patch
```

I'm assuming that's what you meant by a sequel? Either way, these packages are all fine so we can always save those for later.

Reviewed-by: nrdxp <nrdxp@users.noreply.github.com>
