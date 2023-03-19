From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baget: remove due to upstream being unmaintained
Date: Sun, 19 Mar 2023 12:16:08 +0000
Message-ID: <222006.rc1141346138@nixpkgs.nixlore.dev>
In-Reply-To: <222006.rc1141345047@nixpkgs.nixlore.dev>
References: <222006@nixpkgs.nixlore.dev> <222006.rc1141345047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222006#discussion_r1141346138
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/baget.nix b/nixos/modules/services/web-apps/baget.nix
> @@ -1,170 +1,16 @@
> [...]
> -  };
> -
> -  configAttrs = recursiveUpdate defaultConfig cfg.extraConfig;
> -
> -  configFormat = pkgs.formats.json {};
> -  configFile = configFormat.generate "appsettings.json" configAttrs;
> +  removed = k: lib.mkRemovedOptionModule [ "config" "services" "baget" k ]
> +    "The baget module was removed due to the upstream package being unmaintained.";

done, however the build still fails since the nixos manual can't be build - `services.baget.enabled` is referenced in the changelog for old NixOS version where it was added. Do I also remove this reference?
