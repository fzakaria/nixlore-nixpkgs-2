From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages:django_4: 4.0.7 -> 4.1
Date: Wed, 10 Aug 2022 17:10:06 +0000
Message-ID: <185809.rc942702285@nixpkgs.nixlore.dev>
In-Reply-To: <185809.rc942678909@nixpkgs.nixlore.dev>
References: <185809@nixpkgs.nixlore.dev> <185809.rc942678909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185809#discussion_r942702285
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django/4.nix b/pkgs/development/python-modules/django/4.nix
> @@ -39,23 +39,26 @@
> [...]
>      (substituteAll {
>        src = ./django_4_set_geos_gdal_lib.patch;
>        geos = geos;
>        gdal = gdal;
>        extension = stdenv.hostPlatform.extensions.sharedLibrary;
> -    });
> +    }))
> +     ./django_4_sqlite.patch

it is a modified patch and excludes a diff to a release document (which is not found in the package). I haven't worked with `excludes` yet. Would that be a use case?
