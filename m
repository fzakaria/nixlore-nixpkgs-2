From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] segger-systemview: init at 352a
Date: Tue, 05 Nov 2024 17:52:47 +0000
Message-ID: <214195.c2457822890@nixpkgs.nixlore.dev>
In-Reply-To: <214195@nixpkgs.nixlore.dev>
References: <214195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214195#issuecomment-2457822890
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, sorry that this PR was dormant for a long time.

> If I could, I would just provide this package out-of tree, similar to how e.g. Arch (https://aur.archlinux.org/packages/jlink-systemview) does it, but this does not work for nixpkgs. I do not have the bandwidth to maintain an eternal fork for a simple package.

This is totally possible – since this is a leaf package that other packages don’t depend on, you can put up a repository containing just the additional packages that users can overlay on top of Nixpkgs. Flakes can help do this, and there are already a lot of third‐party repositories doing this (e.g. [rust-overlay](https://github.com/oxalica/rust-overlay), [nixos-cosmic](https://github.com/lilyinstarlight/nixos-cosmic), and even from before flakes were a thing the [Nix User Repository](https://github.com/nix-community/NUR)).

I would encourage you to do that since we removed Qt 4 two and a half years ago and really don’t want to accept new packages using Qt 4 or take up the burden of maintaining them; if anything, we’re trying to reduce out use of Qt 5 in anticipation of it going EOL next year. I think that https://github.com/NixOS/nixpkgs/pull/255185 should not have been accepted either, unfortunately, but it should be simple to provide these packages in your own repository without having to maintain a fork of Nixpkgs. Please let me know if you need any pointers on how to accomplish this.
