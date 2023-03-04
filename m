From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Sat, 04 Mar 2023 18:36:07 +0000
Message-ID: <216245.rc1125512706@nixpkgs.nixlore.dev>
In-Reply-To: <216245.patch.c29b9ef82a8d@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.patch.c29b9ef82a8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1125512706
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/howdy/default.nix b/nixos/modules/services/security/howdy/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +        `services.linux-enable-ir-emitter` for enabling the IR emitter support.
> +      '');
> +
> +      package = mkPackageOptionMD pkgs "howdy" { };
> +
> +      settings = mkOption {
> +        type = settingsType.type;
> +        default = import ./config.nix;

as you've noticed, doing it like this will remove all defaults if just one value is set. it'd be preferable to set defaults in a `config` `mkMerge` instead because that'll keep the defaults present in the module system, eg https://github.com/NixOS/nixpkgs/blob/68196a61c26748d3e53a6803de3d2f8c69f27831/nixos/modules/services/cluster/kubernetes/default.nix#L259

that also allows *removing* a default value, which your current implementation does not.
