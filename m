From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Tue, 25 May 2021 23:07:48 +0000
Message-ID: <124435.rc639266327@nixpkgs.nixlore.dev>
In-Reply-To: <124435@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r639266327
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/conduit.nix b/nixos/modules/services/misc/conduit.nix
> @@ -0,0 +1,118 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.services.conduit;
> +
> +  format = pkgs.formats.toml {};
> +  namespacedSettings.global = cfg.settings;
> +  configFile = format.generate "conduit.toml" namespacedSettings;

```suggestion
  configFile = format.generate "conduit.toml" cfg.settings;
```

What happens if something besides the global section is added? I would recommend against going this route.
