From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firejail: allow to pass options to firejail
Date: Wed, 18 Nov 2020 21:39:48 +0000
Message-ID: <103813.rc526438777@nixpkgs.nixlore.dev>
In-Reply-To: <103813.patch.6fa16462681e@nixpkgs.nixlore.dev>
References: <103813@nixpkgs.nixlore.dev> <103813.patch.6fa16462681e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103813#discussion_r526438777
X-GitHub-Login: stigtsp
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

Would it make sense to have `profile` as a string instead so it's possible to do `profile="firefox"` for instance?
