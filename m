From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Home assistant plugins: pysqueezebox and yeelight
Date: Mon, 31 Aug 2020 04:18:13 +0000
Message-ID: <96689.rc479879465@nixpkgs.nixlore.dev>
In-Reply-To: <96689.patch.334cb5fb9a62@nixpkgs.nixlore.dev>
References: <96689@nixpkgs.nixlore.dev> <96689.patch.334cb5fb9a62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96689#discussion_r479879465
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysqueezebox/default.nix b/pkgs/development/python-modules/pysqueezebox/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  version = "0.4.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "02d73e98314a63a38c314d40942a0b098fb59d2f08ac39b2627cfa73f785cf0d";
> +  };
> +
> +  doCheck = false;

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors. Please see [pythonImportsCheck documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck) for more information.

and please comment as to why tests were disabled.
