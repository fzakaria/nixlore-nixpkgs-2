From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wstunnel: init
Date: Sun, 05 Mar 2023 21:54:53 +0000
Message-ID: <218545.rc1125741257@nixpkgs.nixlore.dev>
In-Reply-To: <218545.rc1125704296@nixpkgs.nixlore.dev>
References: <218545@nixpkgs.nixlore.dev> <218545.rc1125704296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218545#discussion_r1125741257
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wstunnel.nix b/nixos/modules/services/networking/wstunnel.nix
> @@ -0,0 +1,341 @@
> [...]
> +      verboseLogging = mkOption {
> +        description = mdDoc "Enable verbose logging.";
> +        type = types.bool;
> +        default = false;
> +      };
> +
> +      runAsRoot = mkOption {
> +        description = mdDoc "Run `wstunnel` as root. Useful when using `soMark`.";

I decided to drop the `runAsRoot` option altogether and automatically set the relevant capabilities (CAP_NET_ADMIN for the client and CAP_NET_BIND_SERVICE for the server) via the systemd service when needed.
