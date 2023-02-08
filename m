From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Wed, 08 Feb 2023 06:40:27 +0000
Message-ID: <176025.rc1099718713@nixpkgs.nixlore.dev>
In-Reply-To: <176025.rc962895796@nixpkgs.nixlore.dev>
References: <176025@nixpkgs.nixlore.dev> <176025.rc962895796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176025#discussion_r1099718713
X-GitHub-Login: schnusch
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

Generation of the registration file could be moved to a separate unit, that matrix-synapse is made to depend on.
