From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] black-macchiato: init at 1.3.0
Date: Thu, 03 Sep 2020 15:28:00 +0000
Message-ID: <96976.rc483066380@nixpkgs.nixlore.dev>
In-Reply-To: <96976.rc483066011@nixpkgs.nixlore.dev>
References: <96976@nixpkgs.nixlore.dev> <96976.rc483066011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96976#discussion_r483066380
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/black-macchiato/default.nix b/pkgs/development/python-modules/black-macchiato/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner  = "wbolster";
> +    repo   = pname;
> +    rev    = version;
> +    sha256 = "0lc9w50nlbmlzj44krk7kxcia202fhybbnwfh77xixlc7vb4rayl";
> +  };
> +
> +  checkInputs = [ pytestCheckHook black ];

a `pythonImportsCheck` would have also caught this, do you mind adding one?

Please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors. Please see [pythonImportsCheck documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck) for more information.
