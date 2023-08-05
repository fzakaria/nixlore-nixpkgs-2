From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mautrix-whatsapp: init
Date: Sat, 05 Aug 2023 13:29:33 +0000
Message-ID: <246842.rc1285056238@nixpkgs.nixlore.dev>
In-Reply-To: <246842.rc1285040591@nixpkgs.nixlore.dev>
References: <246842@nixpkgs.nixlore.dev> <246842.rc1285040591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246842#discussion_r1285056238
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

I encontered an [error with nix docs](https://github.com/NixOS/nixpkgs/actions/runs/5743104020/job/15566635874) when referencing another module from the default attribute set.
That's when I started doing some research on that topic. I found [this section in nixos manual](https://nixos.org/manual/nixos/stable/#sec-settings-nix-representable) and following that approach moving the default values to the config attribute set.

If you insist, I could moving only the homeserver.domain attribute to settings and leave the rest in `default`.
