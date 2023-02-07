From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.nix-daemon: refactor into mkRemoteBuilderDesc
Date: Tue, 07 Feb 2023 17:33:07 +0000
Message-ID: <189837.rc1098988769@nixpkgs.nixlore.dev>
In-Reply-To: <189837@nixpkgs.nixlore.dev>
References: <189837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189837#discussion_r1098988769
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/remote-builder.nix b/nixos/modules/services/misc/remote-builder.nix
> @@ -0,0 +1,133 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;
> +
> +let
> +
> +  mkRemoteBuilderDesc = config:

This doesn't need to be a function, because the only `config` used is already in scope, even with the same name.
