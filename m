From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/envoy: init
Date: Sat, 02 Apr 2022 22:34:28 +0000
Message-ID: <166894.rc841126788@nixpkgs.nixlore.dev>
In-Reply-To: <166894.patch.1b4b16e1bdc7@nixpkgs.nixlore.dev>
References: <166894@nixpkgs.nixlore.dev> <166894.patch.1b4b16e1bdc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166894#discussion_r841126788
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/envoy.nix b/nixos/modules/services/networking/envoy.nix
> @@ -0,0 +1,76 @@
> [...]
> +      serviceConfig =
> +        let
> +          format = pkgs.formats.json { };
> +          conf = format.generate "envoy.json" cfg.settings;
> +          validateConfig = file:
> +            pkgs.runCommand "validate-envoy-conf" { } ''
> +              ${pkgs.envoy}/bin/envoy --log-level error --mode validate -c "${file}"
> +              ln -s "${file}" "$out"

```suggestion
              cp "${file}" "$out"
```
if the config is not huge a symlink doesn't save a whole lot in terms of disk space, but keeping the source derivation around for the link to point to requires extra disk space for management. with a copy instead of a link the source file derivation can be garbage collected.
