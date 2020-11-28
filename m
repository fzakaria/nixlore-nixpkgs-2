From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Sat, 28 Nov 2020 20:54:38 +0000
Message-ID: <104457.rc532105626@nixpkgs.nixlore.dev>
In-Reply-To: <104457.patch.c646d375d3a2@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev> <104457.patch.c646d375d3a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#discussion_r532105626
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/public-inbox.nix b/nixos/modules/services/mail/public-inbox.nix
> @@ -0,0 +1,569 @@
> [...]
> +    inboxes = mkOption {
> +      description = ''
> +        Inboxes to configure, where attribute names are inbox names.
> +      '';
> +      default = {};
> +      type = types.submodule {
> +        freeformType = types.attrsOf (types.submodule ({name, ...}: {
> +          freeformType = types.attrsOf iniAtom;

`type = types.submodule { freeformType = TYPE; }` should be the same as just `type = TYPE`, so you can remove one level of types here. There's also other places in the module where this applies.
