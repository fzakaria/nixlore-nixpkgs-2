From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd-sysupdate: init
Date: Tue, 18 Jul 2023 10:39:57 +0000
Message-ID: <243995.rc1266588260@nixpkgs.nixlore.dev>
In-Reply-To: <243995.patch.9b4d3b840e05@nixpkgs.nixlore.dev>
References: <243995@nixpkgs.nixlore.dev> <243995.patch.9b4d3b840e05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243995#discussion_r1266588260
X-GitHub-Login: arianvp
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

Bikeshed but name the directory by the name of the manpage?
```suggestion
  definitionsDirectory = pkgs.runCommand "sysupdate.d" { } ''
```
