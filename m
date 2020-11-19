From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firejail: allow to pass options to firejail
Date: Thu, 19 Nov 2020 20:10:32 +0000
Message-ID: <103813.rc527167326@nixpkgs.nixlore.dev>
In-Reply-To: <103813.rc526438777@nixpkgs.nixlore.dev>
References: <103813@nixpkgs.nixlore.dev> <103813.rc526438777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103813#discussion_r527167326
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/firejail.nix b/nixos/modules/programs/firejail.nix
> @@ -25,12 +35,38 @@ in {
> [...]
> +            example = literalExample "''${lib.getBin pkgs.firefox}/bin/firefox";
> +          };
> +          profile = mkOption {
> +            type = types.nullOr types.path;
> +            default = null;
> +            description = "Profile to use";
> +            example = literalExample "''${pkgs.firejail}/etc/firejail/firefox.profile";
> +          };

this would prevent `profile = pkgs.writeText "name" "content"`
