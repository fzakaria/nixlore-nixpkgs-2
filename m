From: "mutantmell" <mutantmell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd.network: move unit file generation code into a util
Date: Sun, 02 Jul 2023 00:20:31 +0000
Message-ID: <240969.rc1249027771@nixpkgs.nixlore.dev>
In-Reply-To: <240969.rc1248974562@nixpkgs.nixlore.dev>
References: <240969@nixpkgs.nixlore.dev> <240969.rc1248974562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240969#discussion_r1249027771
X-GitHub-Login: mutantmell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-network-units.nix b/nixos/lib/systemd-network-units.nix
> @@ -0,0 +1,239 @@
> +{ lib, systemdUtils }:
> +
> +with systemdUtils.unitOptions;
> +with systemdUtils.lib;

Removed the `with systemdUtils.lib`, looks like that was leftover noise from an internal refactor.  The `attrsToSection` was handled with a let binding, as suggested.
