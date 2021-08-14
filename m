From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gocd-server, gocd-agent: 19.3.0-8959 -> 21.2.0-12498
Date: Sat, 14 Aug 2021 11:04:12 +0000
Message-ID: <133901.rc688916561@nixpkgs.nixlore.dev>
In-Reply-To: <133901.rc688915451@nixpkgs.nixlore.dev>
References: <133901@nixpkgs.nixlore.dev> <133901.rc688915451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133901#discussion_r688916561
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

Duplicating the list as a string seems really error-prone, there's got to be a better way.
