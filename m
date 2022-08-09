From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sssd: Add secrets handling (patch originally from @yayayayaka)
Date: Tue, 09 Aug 2022 20:35:53 +0000
Message-ID: <185803.rc941779228@nixpkgs.nixlore.dev>
In-Reply-To: <185803.patch.5ec8223e637b@nixpkgs.nixlore.dev>
References: <185803@nixpkgs.nixlore.dev> <185803.patch.5ec8223e637b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185803#discussion_r941779228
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

How does that work when `dataDir` is any path which does not start with `/var/lib`, e.g. `dataDir = /data/sssd`, it would give a `StateDirectory = "sssd";` and creates a folder in `/var/lib/sssd`, right?
