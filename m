From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pomerium: init at 0.13.3
Date: Fri, 08 Jan 2021 12:59:43 +0000
Message-ID: <108745.rc553929501@nixpkgs.nixlore.dev>
In-Reply-To: <108745.patch.309e836c3348@nixpkgs.nixlore.dev>
References: <108745@nixpkgs.nixlore.dev> <108745.patch.309e836c3348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108745#discussion_r553929501
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/pomerium.nix b/nixos/modules/services/web-servers/pomerium.nix
> @@ -0,0 +1,665 @@
> [...]
> +          cd "$CREDENTIALS_DIRECTORY"
> +        fi
> +        exec ${pkgs.pomerium}/bin/pomerium -config ${cfgFile}
> +      '';
> +      environment = (if cfg.useACMEHost == null then {} else {
> +        CERTIFICATE_FILE = "fullchain.pem";
> +        CERTIFICATE_KEY_FILE = "key.pem";
> +      });

```suggestion
      environment = optionalAttrs (cfg.useACMEHost != null) {
        CERTIFICATE_FILE = "fullchain.pem";
        CERTIFICATE_KEY_FILE = "key.pem";
      };
```
