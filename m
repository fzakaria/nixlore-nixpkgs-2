From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Mon, 05 Sep 2022 13:31:55 +0000
Message-ID: <176025.rc962912398@nixpkgs.nixlore.dev>
In-Reply-To: <176025.patch.9222ff6cb651@nixpkgs.nixlore.dev>
References: <176025@nixpkgs.nixlore.dev> <176025.patch.9222ff6cb651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176025#discussion_r962912398
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-whatsapp.nix b/nixos/modules/services/matrix/mautrix-whatsapp.nix
> @@ -0,0 +1,137 @@
> [...]
> +  registrationFile = "${dataDir}/whatsapp-registration.yaml";
> +  settingsFile = format.generate "config.json" cfg.settings;
> +
> +  startupScript = ''
> +    ${pkgs.yq}/bin/yq -s '.[0].appservice.as_token = .[1].as_token
> +      | .[0].appservice.hs_token = .[1].hs_token
> +      | .[0]' ${settingsFile} ${registrationFile} \
> +      > ${dataDir}/config.yml

Please move this to the bottom of `preStart`, I see no reason to have it here. Then you can move the call to `${pkgs.mautrix-whatsapp}/bin/mautrix-whatsapp` to `ExecStart` and get rid of this startupScript.
