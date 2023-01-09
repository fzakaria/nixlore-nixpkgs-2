From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add 'cookbook', a simple recipe hoster
Date: Mon, 09 Jan 2023 06:25:27 +0000
Message-ID: <209725.rc1064312723@nixpkgs.nixlore.dev>
In-Reply-To: <209725.patch.e01bab08ad7a@nixpkgs.nixlore.dev>
References: <209725@nixpkgs.nixlore.dev> <209725.patch.e01bab08ad7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209725#discussion_r1064312723
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cookbook.nix b/nixos/modules/services/web-apps/cookbook.nix
> @@ -0,0 +1,116 @@
> [...]
> +
> +    services.nginx = {
> +      enable = true;
> +      virtualHosts."${cfg.vhost}" = mkMerge [
> +        (mkIf (cfg.useACMEHost != null) {
> +          forceSSL = true;
> +          useACMEHost = cfg.useACMEHost;
> +        })

ioo it's usually better to expose `forceSSL` and `enableACME` knobs instead of a single `useACMEHost` that does both. that way you can very easily configure both dedicated domains and domains with shared certs.
