From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Fri, 23 Sep 2022 12:25:03 +0000
Message-ID: <191532.rc978578569@nixpkgs.nixlore.dev>
In-Reply-To: <191532.patch.5c71b2335b8e@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.patch.5c71b2335b8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r978578569
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-hcaptcha/default.nix b/pkgs/development/python-modules/django-hcaptcha/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "AndrejZbin";
> +    repo = "django-hCaptcha";
> +    # FIXME: see https://github.com/AndrejZbin/django-hcaptcha/issues/11
> +    rev = "29910669cffe783b2505f842c5da1842bbacd6aa";
> +    sha256 = "sha256-g6I/CKxaRWuXLVhuAe1auC3+gHwcyYhoc/px+OfP4o8=";
> +  };

If the upstream doesn't have tests there is little reason to fetch from GitHub. In that case we then prefer `fetchPypi`, because it requires versioning.
