From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gocd-server, gocd-agent: 19.3.0-8959 -> 21.2.0-12498
Date: Mon, 23 Aug 2021 19:17:54 +0000
Message-ID: <133901.rc694242684@nixpkgs.nixlore.dev>
In-Reply-To: <133901.patch.91025323b6c2@nixpkgs.nixlore.dev>
References: <133901@nixpkgs.nixlore.dev> <133901.patch.91025323b6c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133901#discussion_r694242684
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gocd-server/default.nix b/nixos/modules/services/continuous-integration/gocd-server/default.nix
> @@ -67,9 +67,18 @@ in {
> [...]
> +        '';
> +      };
> +
>        packages = mkOption {
> -        default = [ pkgs.stdenv pkgs.jre pkgs.git config.programs.ssh.package pkgs.nix ];
> -        defaultText = "[ pkgs.stdenv pkgs.jre pkgs.git config.programs.ssh.package pkgs.nix ]";
> +        default = [ pkgs.stdenv pkgs.git config.programs.ssh.package pkgs.nix ];
> +        defaultText = "[ pkgs.stdenv pkgs.git config.programs.ssh.package pkgs.nix ]";

Very minor nitpick: I believe these should be using `literalExample`, so that they can be rendered without quotes
