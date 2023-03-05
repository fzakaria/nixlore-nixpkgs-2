From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wstunnel: init
Date: Sun, 05 Mar 2023 21:55:48 +0000
Message-ID: <218545.rc1125741362@nixpkgs.nixlore.dev>
In-Reply-To: <218545.rc1125704416@nixpkgs.nixlore.dev>
References: <218545@nixpkgs.nixlore.dev> <218545.rc1125704416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218545#discussion_r1125741362
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wstunnel.nix b/nixos/modules/services/networking/wstunnel.nix
> @@ -0,0 +1,341 @@
> [...]
> +      httpProxy = mkOption {
> +        description = mdDoc "Proxy to use to connect to the wstunnel server (`USER:PASS@HOST:PORT`). WARNING: Passwords specified here will be world-readable in the Nix store! To safely pass a password to the service, point the `environmentFile` option to a file containing `PROXY_PASSWORD=<your-password-here>` and set this option to `<user>:$PROXY_PASSWORD@<host>:<port>`.";
> +        type = types.nullOr types.str;
> +        default = null;
> +      };
> +
> +      soMark = mkOption {
> +        description = mdDoc "Mark network packets with the SO_MARK sockoption with the specified value. You probably need to set `runAsRoot` to `true` to use this.";

See above
