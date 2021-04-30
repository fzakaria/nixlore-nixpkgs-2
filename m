From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoipupdate: Replace the old `geoip-updater` module
Date: Fri, 30 Apr 2021 09:23:07 +0000
Message-ID: <121145.rc623739493@nixpkgs.nixlore.dev>
In-Reply-To: <121145.rc623507330@nixpkgs.nixlore.dev>
References: <121145@nixpkgs.nixlore.dev> <121145.rc623507330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121145#discussion_r623739493
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/geoipupdate.nix b/nixos/modules/services/misc/geoipupdate.nix
> @@ -0,0 +1,145 @@
> [...]
> +      LockFile = "/run/geoipupdate/.lock";
> +      LicenseKey = "@license-key@";
> +    };
> +
> +    systemd.services.geoipupdate = {
> +      description = "GeoIP Updater";
> +      after = [ "network-online.target" "nss-lookup.target" ];
> +      wants = [ "network-online.target" ];

I'm not sure. There is a configuration parameter for how long it should retry for on HTTP errors, but it might just give up if there's no network at all.
