From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/modules/busylight: init
Date: Fri, 28 Jul 2023 16:26:18 +0000
Message-ID: <245412.rc1277755520@nixpkgs.nixlore.dev>
In-Reply-To: <245412.rc1277639864@nixpkgs.nixlore.dev>
References: <245412@nixpkgs.nixlore.dev> <245412.rc1277639864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245412#discussion_r1277755520
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/busylight.nix b/nixos/modules/hardware/busylight.nix
> @@ -0,0 +1,25 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;

There are several compelling reasons to avoid using a global `with` statement.

Firstly, employing such a statement imports all the functions from `lib` into your current scope. This can potentially cloud your code's clarity and lead to confusion. A more preferable alternative would be using a targeted statement like `inherit (lib) abc def;` which enhances the readability of your code. This way, you can accurately trace the origin of each function.

Secondly, a global `with` statement could interfere with your Language Server Protocol (LSP). Given that the entire `lib` scope is imported, your LSP might struggle to pinpoint the sources of various functions, resulting in a poor development experience.

There are additional considerations regarding this topic that fall outside my expertise, but I encourage you to post this question on discourse for a more comprehensive discussion.

You can find a very good article about that on [nix.dev](https://nix.dev/recipes/best-practices#with-scopes).

There is also this [RFC](https://github.com/r-burns/nixos-rfcs/blob/rfc-inherit-as-list/rfcs/0110-inherit-as-list.md) where you could learn more information.
