From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Sun, 19 Sep 2021 14:55:29 +0000
Message-ID: <133984.c922486795@nixpkgs.nixlore.dev>
In-Reply-To: <133984@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#issuecomment-922486795
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand where the problem lies. The patch file looks fine to me...

@malte-v the patch is fine but `buildGoModule`'s `go-modules` inherits `patches` without inheriting `patchFlags`, loosing the `-p2`.
I was unable to reproduce the problem at first because of the fixed-output-derivation being already in my Nix store from a time where the patch was not yet there (applying that patch does not change the `vendorSha256` hash).

- [X] Add a commit to fix `buildGoModule`, removing the need for passing `patches` and `patchFlags` through `overrideModAttrs`.
- [X] Rename `gitsrht-dispatcher` to `gitsrht-dispatch`.
