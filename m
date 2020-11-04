From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add md4c, pymd4c and mdpo packages
Date: Wed, 04 Nov 2020 20:30:30 +0000
Message-ID: <102668.rc517613448@nixpkgs.nixlore.dev>
In-Reply-To: <102668.patch.536cb7e40563@nixpkgs.nixlore.dev>
References: <102668@nixpkgs.nixlore.dev> <102668.patch.536cb7e40563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102668#discussion_r517613448
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mdpo/default.nix b/pkgs/development/python-modules/mdpo/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +, buildPythonPackage
> +, fetchPypi
> +, polib
> +, pymd4c
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "mdpo";

from the description, this sounds like it's meant to be used an cli utility.

please add the following to `pkgs/top-level/all-packages.nix` to export this as an application:
```
  mdpo = with python3Packages; toPythonApplication mdpo;
```
