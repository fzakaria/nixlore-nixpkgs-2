From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Split nixos/nix-daemon.nix
Date: Thu, 06 Jul 2023 21:26:22 +0000
Message-ID: <241690.rc1254937604@nixpkgs.nixlore.dev>
In-Reply-To: <241690.rc1254923213@nixpkgs.nixlore.dev>
References: <241690@nixpkgs.nixlore.dev> <241690.rc1254923213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241690#discussion_r1254937604
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nix-daemon.nix b/nixos/modules/services/system/nix-daemon.nix
> @@ -0,0 +1,263 @@
> [...]
> +  nixbldUsers = listToAttrs (map makeNixBuildUser (range 1 cfg.nrBuildUsers));
> +
> +in
> +
> +{
> +  imports = [
> +    ../../config/nix.nix
> +

It declares that you'd need a global nix configuration when you want to use the daemon. It's not technically necessary, but it is informative and potentially useful if someone wants to cherry pick modules.

EDIT: [as mentioned](https://github.com/NixOS/nixpkgs/pull/241690#issuecomment-1624104431)
