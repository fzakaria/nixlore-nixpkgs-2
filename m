From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/service/languagetool: init
Date: Thu, 18 Aug 2022 22:43:50 +0000
Message-ID: <187147.rc949659543@nixpkgs.nixlore.dev>
In-Reply-To: <187147.patch.93943b0d0029@nixpkgs.nixlore.dev>
References: <187147@nixpkgs.nixlore.dev> <187147.patch.93943b0d0029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187147#discussion_r949659543
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/languagetool.nix b/nixos/modules/services/misc/languagetool.nix
> @@ -0,0 +1,82 @@
> [...]
> +        LanguageTool configuration file content.
> +      '';
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +
> +    environment.etc."languagetool.conf".text = cfg.configuration;

this should only be done if the file has to exist in this location (eg for interoperation with a CLI). it's usually better to write the configuration to a file with other means (eg a `pkgs.formats` generator) and use the path that generated instead of a static path in `/etc`
