From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/geoipupdater: Fix initial setup, add stricter security, fix a filename
Date: Mon, 07 Jun 2021 12:06:39 +0000
Message-ID: <126058.rc646526132@nixpkgs.nixlore.dev>
In-Reply-To: <126058.rc646507812@nixpkgs.nixlore.dev>
References: <126058@nixpkgs.nixlore.dev> <126058.rc646507812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126058#discussion_r646526132
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/geoipupdate.nix b/nixos/modules/services/misc/geoipupdate.nix
> @@ -99,9 +99,22 @@ in
>        LockFile = "/run/geoipupdate/.lock";
>      };
>  
> +    systemd.services.geoipupdate-create-db-dir = {

Well, it doesn't work with `DynamicUser`, but other than that it's mostly up to configurability vs simplicity. I don't know if more or less all services look for the databases in `/var/lib/GeoIP`, in which case I guess it would be fine to have it be static.
