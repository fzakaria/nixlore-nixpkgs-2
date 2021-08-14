From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gocd-server, gocd-agent: 19.3.0-8959 -> 21.2.0-12498
Date: Sat, 14 Aug 2021 10:52:34 +0000
Message-ID: <133901.rc688915451@nixpkgs.nixlore.dev>
In-Reply-To: <133901.patch.91025323b6c2@nixpkgs.nixlore.dev>
References: <133901@nixpkgs.nixlore.dev> <133901.patch.91025323b6c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133901#discussion_r688915451
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gocd-agent/default.nix b/nixos/modules/services/continuous-integration/gocd-agent/default.nix
> @@ -35,9 +35,18 @@ in {
> [...]
> +        '';
> +      };
> +
>        packages = mkOption {
> -        default = [ pkgs.stdenv pkgs.jre pkgs.git config.programs.ssh.package pkgs.nix ];
> -        defaultText = "[ pkgs.stdenv pkgs.jre pkgs.git config.programs.ssh.package pkgs.nix ]";
> +        default = [ pkgs.stdenv pkgs.adoptopenjdk-hotspot-bin-15 pkgs.git config.programs.ssh.package pkgs.nix ];
> +        defaultText = "[ pkgs.stdenv pkgs.adoptopenjdk-hotspot-bin-15 pkgs.git config.programs.ssh.package pkgs.nix ]";

A few questions:

- Does this really need a JDK, or is a JRE sufficient? (I'm not all that familiar with the differences, seeing as how `jre` ships a compiler too). There is even `adoptopenjdk-jre-hotspot-bin-15`, which might be a bit smaller.
- This should probably be referencing `cfg.javaPackage`, so that the default is not set in two places. Otherwise, you would be using two different java packages if the user sets `javaPackage` to something different from the default.
- The module is calling java directly by path below, so who looks it up from `PATH`? Does it even need to be in the `packages` list?
