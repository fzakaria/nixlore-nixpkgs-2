From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] weblate: init at 4.13.1, add module
Date: Thu, 01 Sep 2022 21:13:27 +0000
Message-ID: <169797.rc961106735@nixpkgs.nixlore.dev>
In-Reply-To: <169797.rc961041926@nixpkgs.nixlore.dev>
References: <169797@nixpkgs.nixlore.dev> <169797.rc961041926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169797#discussion_r961106735
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/weblate.nix b/nixos/modules/services/web-apps/weblate.nix
> @@ -0,0 +1,398 @@
> [...]
> +  };
> +  environment = {
> +    PYTHONPATH = "${settings_py}";
> +    DJANGO_SETTINGS_MODULE = "settings";
> +    GI_TYPELIB_PATH = "${pkgs.pango.out}/lib/girepository-1.0:${pkgs.harfbuzz}/lib/girepository-1.0";
> +  };
> +  weblate-env = pkgs.writeShellScriptBin
> +    "weblate-env"

It would be nice to expose the `django-admin` stuff so that someone can do `weblate-admin createsuperuser` or whatever.
