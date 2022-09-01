From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] weblate: init at 4.13.1, add module
Date: Thu, 01 Sep 2022 19:40:44 +0000
Message-ID: <169797.rc961036862@nixpkgs.nixlore.dev>
In-Reply-To: <169797.patch.58e74f16fd94@nixpkgs.nixlore.dev>
References: <169797@nixpkgs.nixlore.dev> <169797.patch.58e74f16fd94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169797#discussion_r961036862
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/weblate.nix b/nixos/modules/services/web-apps/weblate.nix
> @@ -0,0 +1,398 @@
> [...]
> +    SITE_TITLE = "Weblate"
> +    SITE_DOMAIN = "${cfg.localDomain}"
> +    # TLS terminates at the reverse proxy, but this setting controls how links to weblate are generated.
> +    ENABLE_HTTPS = True
> +    # TODO disable this, shouldn't be enabled in production
> +    DEBUG = True
> +    DATA_DIR = "/var/lib/weblate"
> +    STATIC_ROOT = "${pkgs.weblate}/lib/${pkgs.python3.libPrefix}/site-packages/weblate/static/"

```suggestion
    STATIC_ROOT = "${pkgs.weblate}/${pkgs.python3.sitePackages}/weblate/static/"
```
