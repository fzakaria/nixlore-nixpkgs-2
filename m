From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add pixelfed module
Date: Sat, 29 Oct 2022 23:07:39 +0000
Message-ID: <191092.rc1008767815@nixpkgs.nixlore.dev>
In-Reply-To: <191092.patch.19dc1f3f99ff@nixpkgs.nixlore.dev>
References: <191092@nixpkgs.nixlore.dev> <191092.patch.19dc1f3f99ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191092#discussion_r1008767815
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pixelfed.nix b/nixos/modules/services/web-apps/pixelfed.nix
> @@ -0,0 +1,366 @@
> [...]
> +  user = "pixelfed";
> +  group = "nginx";
> +
> +  pixelfed = pkgs.pixelfed.override {
> +    dataDir = cfg.dataDir;
> +  };
> +
> +  configFile = pkgs.writeTextFile {

this config file is going to end up in the nix store and compromise the secret
IMHO:

- either we provide a file loading mechanism at runtime to load securely the secrets
- either we do put up some documentation saying this is not secure

can help you with that if needed
