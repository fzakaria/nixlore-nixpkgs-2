From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/geoipupdater: Fix initial setup, add stricter security, fix a filename
Date: Tue, 22 Jun 2021 13:09:46 +0000
Message-ID: <126058.rc656204520@nixpkgs.nixlore.dev>
In-Reply-To: <126058.patch.7cc39b13b00d@nixpkgs.nixlore.dev>
References: <126058@nixpkgs.nixlore.dev> <126058.patch.7cc39b13b00d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126058#discussion_r656204520
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/geoipupdate.nix b/nixos/modules/services/misc/geoipupdate.nix
> @@ -99,9 +99,22 @@ in
> [...]
> +
>      systemd.services.geoipupdate = {
>        description = "GeoIP Updater";
> -      after = [ "network-online.target" "nss-lookup.target" ];
> +      requires = [ "geoipupdate-create-db-dir.service" ];
> +      after = [
> +        "geoipupdate-create-db-dir.service"
> +        "network-online.target"

Does this service handle gracefully when there is not internet connection? I would prefer a network.target here.
