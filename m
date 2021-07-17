From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Sat, 17 Jul 2021 04:26:57 +0000
Message-ID: <104457.rc671607090@nixpkgs.nixlore.dev>
In-Reply-To: <104457.rc625236697@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev> <104457.rc625236697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#discussion_r671607090
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/public-inbox.nix b/nixos/modules/services/mail/public-inbox.nix
> @@ -0,0 +1,557 @@
> [...]
> +          description = "public-inbox configuration.";
> +          type = types.submodule {
> +            freeformType = iniAttrs;
> +            options.css = mkOption {
> +              type = with types; listOf str;
> +              default = [];
> +              description = "The local path name of a CSS file for the PSGI web interface.";
> +            };

@Infinisil, turns out I cannot declare the sub-options directly there because the parent option must be a `mkOption` with a `freeformType` repeated for type-checking to work as expected. I've uploaded a corrected version.
