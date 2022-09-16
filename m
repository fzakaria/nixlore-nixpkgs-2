From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Fri, 16 Sep 2022 18:01:16 +0000
Message-ID: <191532.rc973272098@nixpkgs.nixlore.dev>
In-Reply-To: <191532.patch.83f5c2d5ecb0@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.patch.83f5c2d5ecb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r973272098
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tandoor-recipes/default.nix b/pkgs/applications/misc/tandoor-recipes/default.nix
> @@ -0,0 +1,143 @@
> [...]
> +  py = python3.override {
> +    packageOverrides = self: super: {
> +      django = super.django_4;
> +
> +      # Tests are incompatible with Django 4
> +      django-js-reverse = super.django-js-reverse.overridePythonAttrs (_: {
> +        doCheck = false;
> +      });

See https://github.com/ierror/django-js-reverse/pull/114 for when this isn't needed anymore.
