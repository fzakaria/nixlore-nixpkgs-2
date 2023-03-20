From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/gitea: add nginx configuration
Date: Mon, 20 Mar 2023 01:05:20 +0000
Message-ID: <218020.rc1141525106@nixpkgs.nixlore.dev>
In-Reply-To: <218020.rc1141474910@nixpkgs.nixlore.dev>
References: <218020@nixpkgs.nixlore.dev> <218020.rc1141474910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218020#discussion_r1141525106
X-GitHub-Login: emilylange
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

One could also use `"http://unix:${cfg.settings.server.HTTP_ADDR}"` instead of 
 `"http://unix:/run/gitea/gitea.sock"`.
 
And if we go down that route, it might also be worth setting `cfg.httpAddress = "127.0.0.1"` (which in turn sets `cfg.settings.server.HTTP_ADDR`) when `cfg.configureNginx` is enabled to further deduplicate the addresses used and allow something like:

```nix
proxyPass = "http://" +
  (lib.optionalString cfg.enableUnixSocket "unix:") +
  cfg.settings.server.HTTP_ADDR +
  (lib.optionalString (!cfg.enableUnixSocket) ":${toString cfg.httpPort}");
```

Or assert `cfg.enableUnixSocket = true` when `cfg.configureNginx = true` instead of just setting the default for it.
That would at least simplify the logic /shrug
