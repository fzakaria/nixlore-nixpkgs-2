From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Mon, 05 Sep 2022 13:13:11 +0000
Message-ID: <176025.rc962895796@nixpkgs.nixlore.dev>
In-Reply-To: <176025.patch.9222ff6cb651@nixpkgs.nixlore.dev>
References: <176025@nixpkgs.nixlore.dev> <176025.patch.9222ff6cb651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176025#discussion_r962895796
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-whatsapp.nix b/nixos/modules/services/matrix/mautrix-whatsapp.nix
> @@ -0,0 +1,137 @@
> [...]
> +
> +    users.groups.mautrix-whatsapp = { };
> +    users.users.mautrix-whatsapp = {
> +      isSystemUser = true;
> +      group = "mautrix-whatsapp";
> +      home = dataDir;
> +    };
> +    services.matrix-synapse.settings.app_service_config_files = [ "${registrationFile}" ];

Unfortunately, you can't do this, since that file won't exist when starting the service for the first time. The user needs to add this to their configuration after the first start.
