From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Sun, 21 Jul 2024 11:40:09 +0000
Message-ID: <251687.rc1685718606@nixpkgs.nixlore.dev>
In-Reply-To: <251687.rc1685523415@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.rc1685523415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1685718606
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cryptpad.nix b/nixos/modules/services/web-apps/cryptpad.nix
> @@ -0,0 +1,262 @@
> +{ config, lib, pkgs, ... }:

Right, I had heard about statix and that's why I had tried it earlier, but looking further it doesn't look like it checks for unused lambda patterns like this - only some antipatterns like `foo = lib.foo;` instead of `inherit (lib) foo;`.

A second look made me found [deadnix](https://github.com/astro/deadnix) and [nil](https://github.com/oxalica/nil); which both found I had one in the cryptpad package (fetchpatch) I've just removed now.

So, yeah, still too many tools; but I've tried setting up some hooks and will hopefully not need reminding anymore now that's done... Anyway, that's getting a bit off topic. Thanks for the reminder :)
