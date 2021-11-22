From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add pythonPackages.csv-diff and dependencies
Date: Mon, 22 Nov 2021 13:15:44 +0000
Message-ID: <146990.rc754266702@nixpkgs.nixlore.dev>
In-Reply-To: <146990.patch.f8cef8ca9128@nixpkgs.nixlore.dev>
References: <146990@nixpkgs.nixlore.dev> <146990.patch.f8cef8ca9128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146990#discussion_r754266702
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-pycodestyle/default.nix b/pkgs/development/python-modules/pytest-pycodestyle/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1clyjypn93hwvz17f4i6n2688835d4y8qsq2aw17d6fkbqiy8mg7";
> +  };
> +
> +  propagatedBuildInputs = [
> +    pycodestyle
> +    pytest

pytest plugins always have pytest in buildInputs so that overriding is easier.
