From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/caddy: add support for caddy v2 (take 2)
Date: Tue, 08 Sep 2020 07:12:27 +0000
Message-ID: <97217.rc484698810@nixpkgs.nixlore.dev>
In-Reply-To: <97217.patch.b8bfe941fa79@nixpkgs.nixlore.dev>
References: <97217@nixpkgs.nixlore.dev> <97217.patch.b8bfe941fa79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97217#discussion_r484698810
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy.nix b/nixos/modules/services/web-servers/caddy.nix
> @@ -5,6 +5,23 @@ with lib;
> [...]
> +    apps.tls.automation.policies = [{
> +      issuer = {
> +        inherit (cfg) ca email;
> +        module = "acme";
> +      };
> +    }];
> +  };
> +  adaptedConfig = importJSON (pkgs.runCommand "caddy-config-adapted.json" { } ''

Avoid use of `importJSON` here and merge JSON files in a derivation. The following should work.

```nix
  adaptedConfig = pkgs.runCommand "caddy-config-adapted.json" { } ''
    ${cfg.package}/bin/caddy adapt \
      --config ${configFile} --adapter ${cfg.adapter} > $out
  '';
  tlsJSON = pkgs.writeText "tls.json" (builtins.toJSON tlsConfig);
  configJSON = pkgs.runCommand "caddy-config.json" { } ''
    ${pkgs.jq}/bin/jq -s '.[0] * .[1]' ${adaptedConfig} ${tlsJSON} > $out
  '';
```
