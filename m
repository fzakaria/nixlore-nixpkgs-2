From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sssd: Add secrets handling (patch originally from @yayayayaka)
Date: Wed, 10 Aug 2022 08:28:25 +0000
Message-ID: <185803.rc942170153@nixpkgs.nixlore.dev>
In-Reply-To: <185803.rc941778573@nixpkgs.nixlore.dev>
References: <185803@nixpkgs.nixlore.dev> <185803.rc941778573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185803#discussion_r942170153
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sssd.nix b/nixos/modules/services/misc/sssd.nix
> @@ -60,22 +88,28 @@ in {
> [...]
> -          ${pkgs.sssd}/bin/sssd -D
> +          ${pkgs.sssd}/bin/sssd -D -c ${settingsFile}
>          '';
>          serviceConfig = {
>            Type = "forking";
>            PIDFile = "/run/sssd.pid";
> +          StateDirectory = baseNameOf dataDir;
> +          EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;

Maybe a comment would be great.
