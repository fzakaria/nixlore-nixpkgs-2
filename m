From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imdbpy: init at 2020.9.25
Date: Fri, 23 Oct 2020 01:22:38 +0000
Message-ID: <101436.rc510544384@nixpkgs.nixlore.dev>
In-Reply-To: <101436.patch.cda313e3cc33@nixpkgs.nixlore.dev>
References: <101436@nixpkgs.nixlore.dev> <101436.patch.cda313e3cc33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101436#discussion_r510544384
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imdbpy/default.nix b/pkgs/development/python-modules/imdbpy/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "2020.9.25";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1p3j9j1jcgbw4626cvgpryhvczy9gzlg0laz6lflgq17m129gin2";
> +  };
> +
> +  patches = [ ./sql_error.patch ]; # Already fixed in master, but not yet in the current release. This can be removed upon the next version update

If it's an upstream commit we can just pull it with `fetchpatch` instead of pulling the patch into our git tree.
