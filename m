From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/system/boot/bootloaders: init
Date: Thu, 08 Feb 2024 19:20:40 +0000
Message-ID: <244907.rc1483489111@nixpkgs.nixlore.dev>
In-Reply-To: <244907.rc1483361741@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev> <244907.rc1483361741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907#discussion_r1483489111
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-bootloader-options.nix b/nixos/lib/make-bootloader-options.nix
> @@ -0,0 +1,35 @@
> +{ lib }:
> +/* Build a bootloader set of options */

> "it definitely should" →

be a module, morally

"Morally" does a lot of heavy lifting in that sentence, which I could be a bit confusing I guess.

Basically what I'm proposing is to change e.g. `boot.loader.systemd-boot` etc to be a submodule, each of which can individually import a module with just these options at the top level.

It does change the structure of the `options` module argument a bit, changing e.g. `options.boot.loader.systemd-boot` to an option instead of a tree of options. Not sure what's the trade-off here; whether that's a change worth making.

Let's consider this idea not a blocker.
