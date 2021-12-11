From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: introduce several new options
Date: Sat, 11 Dec 2021 00:59:25 +0000
Message-ID: <147973.rc767065304@nixpkgs.nixlore.dev>
In-Reply-To: <147973.patch.81a67a3353b0@nixpkgs.nixlore.dev>
References: <147973@nixpkgs.nixlore.dev> <147973.patch.81a67a3353b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147973#discussion_r767065304
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -111,82 +66,195 @@ in
> [...]
> +
> +    services.caddy.extraConfig = concatMapStringsSep "\n" mkVHostConf virtualHosts;
> +
>      systemd.packages = [ cfg.package ];
>      systemd.services.caddy = {
> +      wants = map (hostOpts: "acme-finished-${hostOpts.useACMEHost}-.target") acmeVHosts;
> +      after = map (hostOpts: "acme-selfsigned-${hostOpts.useACMEHost}.service") acmeVHosts;
> +      before = map (hostOpts: "acme-${hostOpts.useACMEHost}.service") acmeVHosts;

:+1: this is the right way to depend on acme for a web server
