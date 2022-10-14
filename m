From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/grafana: refactor for RFC42
Date: Fri, 14 Oct 2022 18:34:46 +0000
Message-ID: <191768.rc996034413@nixpkgs.nixlore.dev>
In-Reply-To: <191768.patch.9f963f36e521@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev> <191768.patch.9f963f36e521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768#discussion_r996034413
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
> @@ -5,86 +5,30 @@ with lib;
>  let
>    cfg = config.services.grafana;
>    opt = options.services.grafana;
> +  settingsFormat = pkgs.formats.yaml {};

IMHO this isn't really descriptive. How about `provisioningSettingsFormat`? IIRC the entire provisioning does YAML anyways.
