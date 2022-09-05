From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Mon, 05 Sep 2022 13:46:58 +0000
Message-ID: <176025.rc962926016@nixpkgs.nixlore.dev>
In-Reply-To: <176025.patch.9222ff6cb651@nixpkgs.nixlore.dev>
References: <176025@nixpkgs.nixlore.dev> <176025.patch.9222ff6cb651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176025#discussion_r962926016
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-whatsapp.nix b/nixos/modules/services/matrix/mautrix-whatsapp.nix
> @@ -0,0 +1,137 @@
> [...]
> +
> +let
> +  cfg = config.services.mautrix-whatsapp;
> +  dataDir = "/var/lib/mautrix-whatsapp";
> +  format = pkgs.formats.json {};
> +
> +  registrationFile = "${dataDir}/whatsapp-registration.yaml";
> +  settingsFile = format.generate "config.json" cfg.settings;

```suggestion
  settingsFormat = pkgs.formats.json {};

  registrationFile = "${dataDir}/whatsapp-registration.yaml";
  settingsFile = settingsFormat.generate "config.json" cfg.settings;
```
Let's call this `settingsFormat`. It's more descriptive and this is also the name of this variable in `mautrix-telegram.nix`.
