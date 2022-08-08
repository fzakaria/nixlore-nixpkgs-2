From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: update to 1.8.0, python3Packages.django-q: add gador as maintainer, switch to GitHub
Date: Mon, 08 Aug 2022 22:00:18 +0000
Message-ID: <185669.rc940700733@nixpkgs.nixlore.dev>
In-Reply-To: <185669.rc940585099@nixpkgs.nixlore.dev>
References: <185669@nixpkgs.nixlore.dev> <185669.rc940585099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185669#discussion_r940700733
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
> @@ -19,6 +20,17 @@ let
>      packageOverrides = self: super: {
>        django = super.django_4;
>  
> +      # use paperless-ngx version of django-q
> +      # see https://github.com/paperless-ngx/paperless-ngx/pull/1014
> +      django-q = super.django-q.overridePythonAttrs (oldAttrs: rec {
> +        src = fetchFromGitHub {

I would leave it, as is. The fork didn't change the version either, and paperless-ngx is a leaflet package, so it shouldn't conflict with any downstream packages
