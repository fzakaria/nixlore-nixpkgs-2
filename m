From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Mycroft
Date: Tue, 01 Mar 2022 21:09:01 +0000
Message-ID: <161596.rc817141825@nixpkgs.nixlore.dev>
In-Reply-To: <161596.patch.46a0f4308cd1@nixpkgs.nixlore.dev>
References: <161596@nixpkgs.nixlore.dev> <161596.patch.46a0f4308cd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161596#discussion_r817141825
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/mycroft.nix b/nixos/modules/services/home-automation/mycroft.nix
> @@ -0,0 +1,105 @@
> [...]
> +}:
> +
> +with lib;
> +
> +let
> +  cfg = config.services.mycroft;
> +
> +  format = pkgs.formats.json {};

```suggestion
  format = pkgs.formats.json {};
  configFile = settingsFormat.generate "mycroft.json" cfg.settings;
```
