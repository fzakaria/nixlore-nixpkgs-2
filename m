From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] weblate: init at 4.13.1, add module
Date: Thu, 01 Sep 2022 14:47:52 +0000
Message-ID: <169797.rc960749891@nixpkgs.nixlore.dev>
In-Reply-To: <169797.rc950828107@nixpkgs.nixlore.dev>
References: <169797@nixpkgs.nixlore.dev> <169797.rc950828107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169797#discussion_r960749891
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/weblate.nix b/nixos/modules/services/web-apps/weblate.nix
> @@ -0,0 +1,398 @@
> [...]
> +      virtualHosts."${cfg.localDomain}" = {
> +
> +        forceSSL = true;
> +        enableACME = true;
> +
> +        locations = {
> +          "= /favicon.ico".alias = "${pkgs.weblate}/lib/${pkgs.python3.libPrefix}/site-packages/weblate/static/favicon.ico";
> +          "/static/".alias = "${pkgs.weblate}/lib/${pkgs.python3.libPrefix}/site-packages/weblate/static/";

I'm not sure I understand your proposition? The `/` route must already be served by the uwsgi unix domain socket, so it's necessary to explicitly route only `/static/`.
