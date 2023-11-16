From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/gitea: add nginx configuration
Date: Thu, 16 Nov 2023 12:40:16 +0000
Message-ID: <218020.rc1395634433@nixpkgs.nixlore.dev>
In-Reply-To: <218020.patch.f39ed76034fc@nixpkgs.nixlore.dev>
References: <218020@nixpkgs.nixlore.dev> <218020.patch.f39ed76034fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218020#discussion_r1395634433
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -478,6 +505,47 @@ in
> [...]
>  
> +    services.nginx = lib.mkIf cfg.configureNginx {
> +      enable = true;
> +      virtualHosts."${cfg.settings.server.DOMAIN}" = {
> +        root = "/var/empty";
> +
> +        locations."/" = {
> +          proxyPass = if (cfg.settings.server.PROTOCOL == "http+unix") then "http://unix:${cfg.settings.server.HTTP_ADDR}" else "http://127.0.0.1:${toString cfg.httpPort}";

When deploying this, I encountered this error:

```
       error: The option `services.nginx.virtualHosts."git.supersandro.de".locations."/".proxyPass' has conflicting definition values:
       - In `/nix/store/7z411i6gb3szhc9hxbiilr6plmxsml9s-source/machines/hydrogen/configuration.nix': "http://gitea"
       - In `/nix/store/shb47577aqvq18559ic15g83379fajy6-source/nixos/modules/services/misc/gitea.nix': "http://unix:/run/gitea/gitea.sock"
```

which I think is acceptable after activating the option but I think we could switch to upstreams but I am totally fine with moving this into another PR.
