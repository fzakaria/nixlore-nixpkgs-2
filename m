From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd.network: move unit file generation code into a util
Date: Sat, 01 Jul 2023 20:58:31 +0000
Message-ID: <240969.rc1248974562@nixpkgs.nixlore.dev>
In-Reply-To: <240969.patch.d51ebb617312@nixpkgs.nixlore.dev>
References: <240969@nixpkgs.nixlore.dev> <240969.patch.d51ebb617312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240969#discussion_r1248974562
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-network-units.nix b/nixos/lib/systemd-network-units.nix
> @@ -0,0 +1,239 @@
> +{ lib, systemdUtils }:
> +
> +with systemdUtils.unitOptions;
> +with systemdUtils.lib;

How does the rest of this file look like without these two `with` statements? Having multiple `with` makes it quite hard to understand where what is coming from…

I'd probably add a `attrsToSection = systemdUtils.lib;` in the let binding.
