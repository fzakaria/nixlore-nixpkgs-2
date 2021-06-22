From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/geoipupdater: Fix initial setup, add stricter security, fix a filename
Date: Tue, 22 Jun 2021 15:23:44 +0000
Message-ID: <126058.rc656331131@nixpkgs.nixlore.dev>
In-Reply-To: <126058.rc656204520@nixpkgs.nixlore.dev>
References: <126058@nixpkgs.nixlore.dev> <126058.rc656204520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126058#discussion_r656331131
X-GitHub-Login: talyz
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

I haven't tried running it without network, but I would imagine it just fails to run and that's that. I really want the first run to be when the network is available, though, and there's no point in running the service until a connection has been established, since it's guaranteed to fail. This seems to match the intended use case for the target well, reading its section at https://www.freedesktop.org/wiki/Software/systemd/NetworkTarget/:

> ...its primary purpose is network client software that cannot operate without network
