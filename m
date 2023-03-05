From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wstunnel: init
Date: Sun, 05 Mar 2023 17:27:21 +0000
Message-ID: <218545.rc1125704354@nixpkgs.nixlore.dev>
In-Reply-To: <218545.patch.2cc3a13bd246@nixpkgs.nixlore.dev>
References: <218545@nixpkgs.nixlore.dev> <218545.patch.2cc3a13bd246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218545#discussion_r1125704354
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wstunnel.nix b/nixos/modules/services/networking/wstunnel.nix
> @@ -0,0 +1,341 @@
> [...]
> +      websocketPingInterval = mkOption {
> +        description = mdDoc "Do a heartbeat ping every N seconds to keep up the websocket connection.";
> +        type = types.nullOr types.int;
> +        default = null;
> +      };
> +
> +      upgradeCredentials = mkOption {
> +        description = mdDoc "Use these credentials to authenticate during the HTTP upgrade request (Basic authorization type, `USER:[PASS]`). WARNING: Passwords specified here will be world-readable in the Nix store! To safely pass a password to the service, point the `environmentFile` option to a file containing `HTTP_PASSWORD=<your-password-here>` and set this option to `<user>:$HTTP_PASSWORD`.";

```suggestion
        description = mdDoc ''
          Use these credentials to authenticate during the HTTP upgrade request (Basic authorization type, `USER:[PASS]`).
          
          WARNING: Passwords specified here will be world-readable in the Nix store! To safely pass a password to the service, point the `environmentFile` option to a file containing `HTTP_PASSWORD=<your-password-here>` and set this option to `<user>:$HTTP_PASSWORD`.
        '';
```
