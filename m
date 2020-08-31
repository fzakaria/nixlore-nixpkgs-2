From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django-user-agents: init at 0.4.0
Date: Mon, 31 Aug 2020 20:02:58 +0000
Message-ID: <96866.rc480368219@nixpkgs.nixlore.dev>
In-Reply-To: <96866.patch.ea23eb509bd6@nixpkgs.nixlore.dev>
References: <96866@nixpkgs.nixlore.dev> <96866.patch.ea23eb509bd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96866#discussion_r480368219
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-user-agents/default.nix b/pkgs/development/python-modules/django-user-agents/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "0.4.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "051m98z8n6lh159sn9fpj51hnmycdvsl6yd0cxl0xqyf8qhsxa6d";
> +  };
> +
> +  doCheck = false;

please comment as to why they are disabled

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors. Please see [pythonImportsCheck documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck) for more information.
