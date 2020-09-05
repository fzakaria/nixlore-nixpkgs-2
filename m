From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd: build libudev.so "separately"
Date: Sat, 05 Sep 2020 09:18:19 +0000
Message-ID: <97051.c687577149@nixpkgs.nixlore.dev>
In-Reply-To: <97051@nixpkgs.nixlore.dev>
References: <97051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97051#issuecomment-687577149
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We /can't/ use aliases.nix, as it'd fail `grahamcofborg-eval-package-list-no-aliases` - they're only meant for backwards compatibility for thing referring to it outside of nixpkgs (IMHO a questionable thing anyways, as semantics might change too).

Creating a `udev = systemd;` alias outside `aliases.nix` doesn't really provide a lot of value IMHO - we effectively don't know it's wrong, and whether packages really need systemd or udev.

Given the dependency cycle has been resolved for now with https://github.com/NixOS/nixpkgs/pull/97008, and we don't need to rush this, can we give this some more research?

I could envision `udev.dev` shipping both `udev.pc` and `libudev.pc`, with udev binaries in `udev.bin/udev.out`, and libudev in `udev.lib`.
