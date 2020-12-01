From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firejail: allow to pass options to firejail
Date: Tue, 01 Dec 2020 14:28:28 +0000
Message-ID: <103813.rc533448204@nixpkgs.nixlore.dev>
In-Reply-To: <103813.rc526438777@nixpkgs.nixlore.dev>
References: <103813@nixpkgs.nixlore.dev> <103813.rc526438777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103813#discussion_r533448204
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

Sorry forgot this PR, yes that was a use-case I didn't consider. :)
