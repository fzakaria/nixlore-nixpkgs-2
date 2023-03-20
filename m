From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/gitea: add nginx configuration
Date: Mon, 20 Mar 2023 10:12:44 +0000
Message-ID: <218020.rc1141891775@nixpkgs.nixlore.dev>
In-Reply-To: <218020.rc1141474910@nixpkgs.nixlore.dev>
References: <218020@nixpkgs.nixlore.dev> <218020.rc1141474910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218020#discussion_r1141891775
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -454,6 +479,47 @@ in
> [...]
>  
> +    services.nginx = lib.mkIf cfg.configureNginx {
> +      enable = true;
> +      virtualHosts."${cfg.domain}" = {
> +        root = "/var/empty";
> +
> +        locations."/" = {
> +          proxyPass = (if cfg.enableUnixSocket then "http://unix:/run/gitea/gitea.sock" else "http://127.0.0.1:${toString cfg.httpPort}");

Update to:
```
proxyPass = if cfg.enableUnixSocket then "http://unix:${cfg.settings.server.HTTP_ADD}" else "http://127.0.0.1:${toString cfg.httpPort}";
```

> And if we go down that route, it might also be worth setting `cfg.httpAddress = "127.0.0.1"` (which in turn sets `cfg.settings.server.HTTP_ADDR`) when `cfg.configureNginx` is enabled to further deduplicate the addresses used and allow something like:

By default `HTTP_ADDR = "0.0.0.0";`, not `127.0.0.1`.

> Or assert `cfg.enableUnixSocket = true` when `cfg.configureNginx = true` instead of just setting the default for it.
> That would at least simplify the logic /shrug

Change to:
```
     enableUnixSocket = mkOption {
        type = types.bool;
        default = cfg.configureNginx;
```
or:
```
     enableUnixSocket = mkOption {
        type = types.bool;
        default = true;
```
?
