From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Content addressed mailutils fails to build
Date: Wed, 05 May 2021 19:12:54 +0000
Message-ID: <121813.c832941955@nixpkgs.nixlore.dev>
In-Reply-To: <121813@nixpkgs.nixlore.dev>
References: <121813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121813#issuecomment-832941955
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m not sure of why exactly this causes the subsequent errors, but 

> mailutils> ;;; note: source file /nix/store/khmdhnv5yanj18800x3v3lj7psx9bf5s-guile-2.2.7/share/guile/2.2/ice-9/eval.scm
> mailutils> ;;;       newer than compiled /nix/store/khmdhnv5yanj18800x3v3lj7psx9bf5s-guile-2.2.7/lib/guile/2.2/ccache/ice-9/eval.go

is a direct consequence of https://github.com/NixOS/nix/issues/4775 .

> @regnat has been able to reproduce this (non-deterministically), so I'm curious what his easy reproducer is.

My reproducer is simply `nix build github:regnat/nixpkgs/everything-ca#mailutils` (where the `everything-ca` flake is `nixos-unstable` with `contentAddressedByDefault = true;`).

The reason why it wasn’t deterministic for me is that the second machine in which I tried to build it had the first one as a substituter, so the `guile` derivation hadn’t been built locally but had been fetched − and as such wasn’t affected by NixOS/nix#4775 .
