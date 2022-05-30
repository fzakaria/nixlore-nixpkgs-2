From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paperless-ngx: 1.6.0 -> 1.7.1
Date: Mon, 30 May 2022 08:49:38 +0000
Message-ID: <170781.rc884581705@nixpkgs.nixlore.dev>
In-Reply-To: <170781.rc884500009@nixpkgs.nixlore.dev>
References: <170781@nixpkgs.nixlore.dev> <170781.rc884500009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170781#discussion_r884581705
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
> @@ -17,9 +17,13 @@
> [...]
> +      django = super.django_4;
> +
> +      # django-extensions 3.1.5 is required by paperless-ngx, but its tests are incompatible with Django 4
> +      django-extensions = super.django-extensions.overridePythonAttrs (_: {
> +        doCheck = false;
> +      });
>  
> -      # Incompatible with aioredis 2

I had removed it because:
- It is missing a subject and thus sounds confusing to me, even though I'm familiar with the code.
- The Django package override would require a similar comment (`paperless-ngx is incompatible with Django 3`).

I've now added a similar comment to the whole package override section.
