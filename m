From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd-sysupdate: init
Date: Tue, 18 Jul 2023 10:59:40 +0000
Message-ID: <243995.rc1266607864@nixpkgs.nixlore.dev>
In-Reply-To: <243995.rc1266588260@nixpkgs.nixlore.dev>
References: <243995@nixpkgs.nixlore.dev> <243995.rc1266588260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243995#discussion_r1266607864
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/sysupdate.nix b/nixos/modules/system/boot/systemd/sysupdate.nix
> @@ -0,0 +1,87 @@
> [...]
> +    "${name}.conf"
> +    (lib.generators.toINI { } transferDefinition);
> +
> +  listOfDefinitions = lib.mapAttrsToList
> +    writeDefinition
> +    (lib.filterAttrs (k: _: !(lib.hasPrefix "_" k)) cfg.transfers);
> +
> +  definitionsDirectory = pkgs.runCommand "systemd-sysupdate-definitions" { } ''

I think that's worth doing. However I don't have a good idea yet how to do it. There are subtle differences to e.g. the repart module. Can we do this in a separate PR?
