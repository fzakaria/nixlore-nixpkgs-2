From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] v2raya: init at unstable-2022-02-06
Date: Thu, 17 Feb 2022 11:51:50 +0000
Message-ID: <158554.rc808967269@nixpkgs.nixlore.dev>
In-Reply-To: <158554.patch.0caf6579ab15@nixpkgs.nixlore.dev>
References: <158554@nixpkgs.nixlore.dev> <158554.patch.0caf6579ab15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158554#discussion_r808967269
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/v2raya.nix b/nixos/modules/services/networking/v2raya.nix
> @@ -0,0 +1,34 @@
> [...]
> +  options = {
> +    services.v2raya = {
> +      enable = lib.options.mkEnableOption "the v2rayA service";
> +    };
> +  };
> +
> +  config = lib.mkIf config.services.v2raya.enable {
> +    environment.systemPackages = [ pkgs.v2raya ];

Is it necessary to add v2rayA into global environment? This module is about a service instead of a program.
