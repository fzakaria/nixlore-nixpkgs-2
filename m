From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-leaflet: init at 0.29.0
Date: Wed, 14 Jun 2023 22:27:57 +0000
Message-ID: <236107.rc1230234914@nixpkgs.nixlore.dev>
In-Reply-To: <236107.rc1222525132@nixpkgs.nixlore.dev>
References: <236107@nixpkgs.nixlore.dev> <236107.rc1222525132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236107#discussion_r1230234914
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-leaflet/default.nix b/pkgs/development/python-modules/django-leaflet/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    django
> +  ];
> +
> +  # The tests seem to be impure.
> +  # They are throwing a error about unset configs:
> +  # > django.core.exceptions.ImproperlyConfigured: Requested setting LEAFLET_CONFIG, but settings are not configured. You must either define the environment variable DJANGO_SETTINGS_MODULE or call settings.configure() before accessing settings.
> +  doCheck = false;
> +

This sadly doesn't work either because of the same error doCheck throws. But the package in general seems to work because another package I'm currently working on uses it as a dependency and works fine.
