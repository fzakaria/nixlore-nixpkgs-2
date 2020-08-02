From: "Stekke" <Stekke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dokuwiki: fix https redirect
Date: Sun, 02 Aug 2020 14:12:31 +0000
Message-ID: <94551.rc464082858@nixpkgs.nixlore.dev>
In-Reply-To: <94551.rc464079081@nixpkgs.nixlore.dev>
References: <94551@nixpkgs.nixlore.dev> <94551.rc464079081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94551#discussion_r464082858
X-GitHub-Login: Stekke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dokuwiki.nix b/nixos/modules/services/web-apps/dokuwiki.nix
> @@ -321,7 +321,7 @@ in
>        enable = true;
>        virtualHosts = mapAttrs (hostName: cfg:  mkMerge [ cfg.nginx {
>          root = mkForce "${pkg hostName cfg}/share/dokuwiki";
> -        extraConfig = "fastcgi_param HTTPS on;";
> +        extraConfig = if cfg.nginx.addSSL || cfg.nginx.forceSSL || cfg.nginx.onlySSL || cfg.nginx.enableACME then "fastcgi_param HTTPS on;" else "";

Thanks! We run an internal dns server, that is also not reachable from the internet.
