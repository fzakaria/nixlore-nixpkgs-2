From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Fri, 03 Jun 2022 03:39:22 +0000
Message-ID: <176025.rc888584322@nixpkgs.nixlore.dev>
In-Reply-To: <176025.patch.aa82e13c8f27@nixpkgs.nixlore.dev>
References: <176025@nixpkgs.nixlore.dev> <176025.patch.aa82e13c8f27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176025#discussion_r888584322
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-whatsapp.nix b/nixos/modules/services/misc/mautrix-whatsapp.nix
> @@ -0,0 +1,137 @@
> [...]
> +          displayname_template = "{{if .Notify}}{{.Notify}}{{else}}{{.Jid}}{{end}}";
> +          command_prefix = "!wa";
> +          permissions."*" = "relay";
> +        };
> +        relay = {
> +          enabled = true;
> +          management = "!whatsappbot:${toString(config.services.matrix-synapse.settings.server_name)}";
> +        };

```suggestion
          relay = {
            enabled = true;
            management = "!whatsappbot:${toString(config.services.matrix-synapse.settings.server_name)}";
          };
        };
```
`relay` goes in side `bridge`
