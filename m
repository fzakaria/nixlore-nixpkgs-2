From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.flask-autoindex: mark as broken
Date: Fri, 24 Feb 2023 20:48:01 +0000
Message-ID: <218001.rc1117627456@nixpkgs.nixlore.dev>
In-Reply-To: <218001.rc1117287483@nixpkgs.nixlore.dev>
References: <218001@nixpkgs.nixlore.dev> <218001.rc1117287483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218001#discussion_r1117627456
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-autoindex/default.nix b/pkgs/development/python-modules/flask-autoindex/default.nix
> @@ -1,28 +1,38 @@
> [...]
> -, pathlib
> +, pythonOlder
> +, unittestCheckHook
>  }:
>  
>  buildPythonPackage rec {
> -  pname = "Flask-AutoIndex";
> +  pname = "flask-autoindex";

> Do we have a policy to normalize the names of python modules?

We do, from https://nixos.org/manual/nixpkgs/stable/#contributing:

> Attribute names in python-packages.nix as well as pnames should match the library’s name on PyPI, but be normalized according to [PEP 0503](https://www.python.org/dev/peps/pep-0503/#normalized-names). This means that characters should be converted to lowercase and . and _ should be replaced by a single -...
