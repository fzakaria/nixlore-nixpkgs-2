From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap: point bootstrap sources to tarballs.nixos.org
Date: Thu, 15 Jun 2023 05:58:28 +0000
Message-ID: <232576.c1592415619@nixpkgs.nixlore.dev>
In-Reply-To: <232576@nixpkgs.nixlore.dev>
References: <232576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232576#issuecomment-1592415619
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yes, now I remember why my scheme is doomed to fail:

It isn't documented in the manual, but [`builder="builtins:fetchurl"`](https://github.com/NixOS/nix/blob/master/src/libexpr/fetchurl.nix#L19) is the "cheat code" that lets you skip the restricted-mode `allowed-uris` check.  If you use `builtins.fetchurl` or `builtins.fetchGit` or `builtins.fetchTarball` you don't get to skip that check.

There is no `builder="builtins:fetchgit"` or `builder="builtins:fetchtarball"`.

In fact, there is no "cheat-code" that lets you access any of the `libarchive` unpacking functionality that is built into Nix (except for `xz`-decompression).

That became a problem for NixOS's channels, so another "cheat-code" was added for that use case: [`builder="builtins:unpack-channel"`](https://github.com/NixOS/nix/blob/2e47e539538e4c87849d675939d20e91f65885a6/src/nix-channel/unpack-channel.nix#L4).  But [it barfs](https://github.com/NixOS/nix/blob/2e47e539538e4c87849d675939d20e91f65885a6/src/libstore/builtins/unpack-channel.cc#L23) if the tarball contains more than one file.

So yeah, we have to put a `nar` somewhere.

Anyways, the [split-it-into-two-PRs](https://github.com/NixOS/nixpkgs/pull/232576/#discussion_r1230389070) part of my review still stands; if you could please address that I'll approve this, we can merge it, and start waiting for Hydra to do the build.
