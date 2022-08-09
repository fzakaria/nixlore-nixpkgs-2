From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sssd: Add secrets handling (patch originally from @yayayayaka)
Date: Tue, 09 Aug 2022 20:34:22 +0000
Message-ID: <185803.rc941778046@nixpkgs.nixlore.dev>
In-Reply-To: <185803.patch.5ec8223e637b@nixpkgs.nixlore.dev>
References: <185803@nixpkgs.nixlore.dev> <185803.patch.5ec8223e637b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185803#discussion_r941778046
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sssd.nix b/nixos/modules/services/misc/sssd.nix
> @@ -3,6 +3,10 @@ with lib;
>  let
>    cfg = config.services.sssd;
>    nscd = config.services.nscd;
> +
> +  dataDir = "/var/lib/sssd";
> +  settingsFile = "${dataDir}/sssd.conf";
> +  settingsFileUnsubstituted = pkgs.writeText "${dataDir}/sssd-unsubsituted.conf" cfg.config;

typo on the actual filename: unsubstituted
