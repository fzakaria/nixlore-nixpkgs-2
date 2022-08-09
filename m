From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sssd: Add secrets handling (patch originally from @yayayayaka)
Date: Tue, 09 Aug 2022 21:20:35 +0000
Message-ID: <185803.rc941813823@nixpkgs.nixlore.dev>
In-Reply-To: <185803.rc941779228@nixpkgs.nixlore.dev>
References: <185803@nixpkgs.nixlore.dev> <185803.rc941779228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185803#discussion_r941813823
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sssd.nix b/nixos/modules/services/misc/sssd.nix
> @@ -60,22 +88,28 @@ in {
> [...]
>            mkdir -p /var/lib/sss/{pubconf,db,mc,pipes,gpo_cache,secrets} /var/lib/sss/pipes/private /var/lib/sss/pubconf/krb5.include.d
> -          ${pkgs.sssd}/bin/sssd -D
> +          ${pkgs.sssd}/bin/sssd -D -c ${settingsFile}
>          '';
>          serviceConfig = {
>            Type = "forking";
>            PIDFile = "/run/sssd.pid";
> +          StateDirectory = baseNameOf dataDir;

Ha, I stand corrected then.
