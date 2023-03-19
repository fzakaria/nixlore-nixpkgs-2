From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baget: remove due to upstream being unmaintained
Date: Sun, 19 Mar 2023 12:09:16 +0000
Message-ID: <222006.rc1141345047@nixpkgs.nixlore.dev>
In-Reply-To: <222006.patch.4062f28a7638@nixpkgs.nixlore.dev>
References: <222006@nixpkgs.nixlore.dev> <222006.patch.4062f28a7638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222006#discussion_r1141345047
X-GitHub-Login: pennae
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

the remainder of this module should probably go into `rename.nix` and the baget module be deleted completely
