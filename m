From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mautrix-whatsapp: init
Date: Sun, 06 Aug 2023 09:17:38 +0000
Message-ID: <246842.rc1285182071@nixpkgs.nixlore.dev>
In-Reply-To: <246842.rc1285040591@nixpkgs.nixlore.dev>
References: <246842@nixpkgs.nixlore.dev> <246842.rc1285040591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246842#discussion_r1285182071
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-whatsapp.nix b/nixos/modules/services/matrix/mautrix-whatsapp.nix
> @@ -0,0 +1,199 @@
> [...]
> +      description = lib.mdDoc ''
> +        List of Systemd services to require and wait for when starting the application service.
> +      '';
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    services.mautrix-whatsapp.settings = {

Done.
But shouldn't the manual be updated then also?
I read Example 32 from the [NixOS manual](https://nixos.org/manual/nixos/stable/#sec-settings-nix-representable) as default values should be defined using `lib.mkDefault`.

As an alternative, I would have used the `freeform module` (Example 33).
