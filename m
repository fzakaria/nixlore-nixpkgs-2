From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.django_3: init at 3
Date: Mon, 31 Aug 2020 14:53:22 +0000
Message-ID: <96604.rc480184743@nixpkgs.nixlore.dev>
In-Reply-To: <96604.rc479647716@nixpkgs.nixlore.dev>
References: <96604@nixpkgs.nixlore.dev> <96604.rc479647716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96604#discussion_r480184743
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3750,12 +3750,14 @@ in {
>  
>    crayons = callPackage ../development/python-modules/crayons{ };
>  
> -  django = self.django_lts;
> +  django = self.django_3_1;

Hi.

I really think it makes the maintenance easier if the “main” django version we support is the LTS one. I initially added the `django_lts` alias to make it clear that `django` is the current LTS and not the latest available version.

I think we could however introduce a `django_latest` or something like this if we wish to offer a more up to date alternative.

An alternative (that would require a fair bit of rework) would be to propose a django subset within the python package set, and instantiate such subset for multiple django versions. I am not sure if going this way is worth the effort but can give a try (later) if you think this could be beneficial.
