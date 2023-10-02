From: "mbalatsko" <mbalatsko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dataprep-ml: init at 0.0.18
Date: Mon, 02 Oct 2023 07:18:52 +0000
Message-ID: <257079.rc1342347995@nixpkgs.nixlore.dev>
In-Reply-To: <257079.rc1342315589@nixpkgs.nixlore.dev>
References: <257079@nixpkgs.nixlore.dev> <257079.rc1342315589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257079#discussion_r1342347995
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dataprep-ml/default.nix b/pkgs/development/python-modules/dataprep-ml/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  # PyPI tarball has no tests
> +  doCheck = false;
> +
> +  # Package import requires NLTK data to be downloaded
> +  # It is the only way to set NLTK_DATA environment variable,
> +  # so that it is available in pythonImportsCheck
> +  env.NLTK_DATA = testNltkData;

I haven't come up with the solution unfortunately :( nltk data are by design nix unfriendly. https://github.com/nltk/nltk/blob/e2d368e00ef806121aaa39f6e5f90d9f8243631b/nltk/data.py#L89-L97
