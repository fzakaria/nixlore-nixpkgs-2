From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] weblate: init at 4.13.1, add module
Date: Thu, 01 Sep 2022 21:12:52 +0000
Message-ID: <169797.rc961106360@nixpkgs.nixlore.dev>
In-Reply-To: <169797.rc961037608@nixpkgs.nixlore.dev>
References: <169797@nixpkgs.nixlore.dev> <169797.rc961037608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169797#discussion_r961106360
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/weblate.nix b/nixos/modules/services/web-apps/weblate.nix
> @@ -0,0 +1,398 @@
> [...]
> +    DATA_DIR = "/var/lib/weblate"
> +    STATIC_ROOT = "${pkgs.weblate}/lib/${pkgs.python3.libPrefix}/site-packages/weblate/static/"
> +    MEDIA_ROOT = "/var/lib/weblate/media"
> +
> +    DATABASES = {
> +      "default": {
> +        "ENGINE": "django.db.backends.postgresql",
> +        "HOST": "/run/postgresql",

Hm, sockets are used here?
