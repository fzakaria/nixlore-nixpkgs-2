From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] weblate: init at 4.13.1, add module
Date: Thu, 01 Sep 2022 21:37:06 +0000
Message-ID: <169797.rc961122505@nixpkgs.nixlore.dev>
In-Reply-To: <169797.rc950828107@nixpkgs.nixlore.dev>
References: <169797@nixpkgs.nixlore.dev> <169797.rc950828107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169797#discussion_r961122505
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

Now I get what you are aiming at, but I don't see the benefits yet.

Is this pattern used anywhere else in Nixpkgs you could point me to?

Is there any existing replacement for the static part of Weblate? I don't see the use case.
