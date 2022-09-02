From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] weblate: init at 4.13.1, add module
Date: Fri, 02 Sep 2022 11:50:23 +0000
Message-ID: <169797.rc961592939@nixpkgs.nixlore.dev>
In-Reply-To: <169797.rc961037608@nixpkgs.nixlore.dev>
References: <169797@nixpkgs.nixlore.dev> <169797.rc961037608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169797#discussion_r961592939
X-GitHub-Login: erictapen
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

Yes, the unix socket is already used. I removed the PASSWORD and PORT option to not cause any confusion.
