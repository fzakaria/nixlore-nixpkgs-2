From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fail2ban: RFC42-ize
Date: Sat, 06 May 2023 13:24:25 +0000
Message-ID: <201907.rc1186697468@nixpkgs.nixlore.dev>
In-Reply-To: <201907.patch.208ee8b2e23d@nixpkgs.nixlore.dev>
References: <201907@nixpkgs.nixlore.dev> <201907.patch.208ee8b2e23d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201907#discussion_r1186697468
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -335,39 +371,41 @@ in
> [...]
> +          # Actions
> +          banaction_allports = cfg.banaction-allports;
> +        };
> +      }
> +
> +      # Block SSH if there are too many failing connection attempts.
> +      (mkIf config.services.openssh.enable {
> +        sshd = mkDefault { settings.port = concatMapStringsSep "," builtins.toString config.services.openssh.ports; };

Maybe move `mkDefault` inside `settings.port`? That way you can extend the jail without having to redefine the ports.
