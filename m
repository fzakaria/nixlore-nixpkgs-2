From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Fri, 23 Sep 2022 12:34:02 +0000
Message-ID: <191532.rc978586753@nixpkgs.nixlore.dev>
In-Reply-To: <191532.patch.284e89493f55@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.patch.284e89493f55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r978586753
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/djangorestframework/default.nix b/pkgs/development/python-modules/djangorestframework/default.nix
> @@ -24,6 +25,14 @@ buildPythonPackage rec {
>      sha256 = "sha256-XmX6DZBZYzVCe72GERplAWt5jIjV/cYercZGb0pYjoc=";
>    };
>  
> +  patches = [
> +    # See https://github.com/encode/django-rest-framework/issues/8608
> +    (fetchpatch {
> +      name = "fix-django-collect-static";
> +      url = "https://patch-diff.githubusercontent.com/raw/encode/django-rest-framework/pull/8591.patch";

Please fetch an explicit commit, not a pull request reference.
