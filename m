From: "skeleten" <skeleten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gocd-server, gocd-agent: 19.3.0-8959 -> 21.2.0-12498
Date: Fri, 10 Sep 2021 13:03:32 +0000
Message-ID: <133901.rc706163364@nixpkgs.nixlore.dev>
In-Reply-To: <133901.rc703933568@nixpkgs.nixlore.dev>
References: <133901@nixpkgs.nixlore.dev> <133901.rc703933568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133901#discussion_r706163364
X-GitHub-Login: skeleten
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
> +        defaultText = literalExample "[ pkgs.stdenv pkgs.git config.programs.ssh.package pkgs.nix ]";

I'm honestly unsure about this and was not able to find information on it. The variables are used for the PATH of the systemd unit, which indeed as a few packages listed as default (https://github.com/NixOS/nixpkgs/blob/nixos-21.05/nixos/modules/system/boot/systemd.nix#L261), though `stdenv` and `nix` are not part  of it.
