From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOps test
Date: Sun, 31 Oct 2021 12:40:07 +0000
Message-ID: <142035.rc739805056@nixpkgs.nixlore.dev>
In-Reply-To: <142035.rc739802948@nixpkgs.nixlore.dev>
References: <142035@nixpkgs.nixlore.dev> <142035.rc739802948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142035#discussion_r739805056
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixops/default.nix b/nixos/tests/nixops/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +      deployer = { config, lib, nodes, pkgs, ... }: {
> +        imports = [ ../../modules/installer/cd-dvd/channel.nix ];
> +        environment.systemPackages = [ nixopsPkg ];
> +        nix.binaryCaches = lib.mkForce [ ];
> +        users.users.person.isNormalUser = true;
> +        virtualisation.writableStore = true;
> +        virtualisation.memorySize = 1024 /*MiB*/;
> +        virtualisation.pathsInNixDB = [

These PRs overlapped, so I couldn't apply the change in advance. Thanks for the reminder. Opened #143993.
