From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Mon, 05 Sep 2022 13:56:04 +0000
Message-ID: <176025.rc962934213@nixpkgs.nixlore.dev>
In-Reply-To: <176025.patch.9222ff6cb651@nixpkgs.nixlore.dev>
References: <176025@nixpkgs.nixlore.dev> <176025.patch.9222ff6cb651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176025#discussion_r962934213
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-whatsapp.nix b/nixos/modules/services/matrix/mautrix-whatsapp.nix
> @@ -0,0 +1,137 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.mautrix-whatsapp = {
> +      description = "Mautrix-WhatsApp Service - A WhatsApp bridge for Matrix";
> +      after = [ "network-online.target" "matrix-synapse.service" ];
> +      wants = [ "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];

```suggestion

    serviceDependencies = mkOption {
      type = with types; listOf str;
      default = optional config.services.matrix-synapse.enable "matrix-synapse.service";
      defaultText = literalExpression ''
        optional config.services.matrix-synapse.enable "matrix-synapse.service"
      '';
      description = lib.mdDoc ''
        List of Systemd services to require and wait for when starting the application service.
      '';
    };
  };

  config = mkIf cfg.enable {
    systemd.services.mautrix-whatsapp = {
      description = "Mautrix-WhatsApp Service - A WhatsApp bridge for Matrix";

      wantedBy = [ "multi-user.target" ];
      wants = [ "network-online.target" ] ++ cfg.serviceDependencies;
      after = [ "network-online.target" ] ++ cfg.serviceDependencies;
```
Let's do this like `mautrix-telegram.nix` already does it. I don't think there are any downsides to this.
