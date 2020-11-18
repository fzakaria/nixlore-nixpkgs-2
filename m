From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.feedparser: 5.2.1 -> 6.0.1
Date: Wed, 18 Nov 2020 06:26:37 +0000
Message-ID: <101635.rc525841374@nixpkgs.nixlore.dev>
In-Reply-To: <101635.patch.1f4449aaf543@nixpkgs.nixlore.dev>
References: <101635@nixpkgs.nixlore.dev> <101635.patch.1f4449aaf543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101635#discussion_r525841374
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sgmllib3k/default.nix b/pkgs/development/python-modules/sgmllib3k/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  disabled = !isPy3k;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1s8jm3dgqabgf8x96931scji679qkhvczlv3qld4qxpsicfgns3q";
> +  };
> +
> +  doCheck = false;  # No tests.

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors. Please see [pythonImportsCheck documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck) for more information.
