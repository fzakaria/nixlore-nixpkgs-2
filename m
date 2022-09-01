From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] weblate: init at 4.13.1, add module
Date: Thu, 01 Sep 2022 21:12:27 +0000
Message-ID: <169797.rc961106078@nixpkgs.nixlore.dev>
In-Reply-To: <169797.rc950828107@nixpkgs.nixlore.dev>
References: <169797@nixpkgs.nixlore.dev> <169797.rc950828107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169797#discussion_r961106078
X-GitHub-Login: RaitoBezarius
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

@erictapen 

I meant it would be nice to have `pkgs.weblate.static` which references to `${pkgs.weblate}/lib/${pkgs.python3.libPrefix}/site-packages/weblate/static/` and have in the module system `cfg.staticPackage` which points to `pkgs.weblate.static` and here you would reference `${cfg.staticPackage}/favicon.ico` for example.

So (1) someone can access to the static part of Weblate (here, it means to build the weblate derivation, so few benefits) (2) someone can replace the static part of Weblate with a patch or something easily.
