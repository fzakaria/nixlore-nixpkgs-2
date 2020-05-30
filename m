From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add python packages: pyensembl and its dependencies, gffutils
Date: Sat, 30 May 2020 20:18:06 +0000
Message-ID: <89213.rc432884155@nixpkgs.nixlore.dev>
In-Reply-To: <89213.patch.f8291a2dd2fc@nixpkgs.nixlore.dev>
References: <89213@nixpkgs.nixlore.dev> <89213.patch.f8291a2dd2fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89213#discussion_r432884155
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gtfparse/default.nix b/pkgs/development/python-modules/gtfparse/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  checkInputs = [ nose six ];
> +  propagatedBuildInputs = [ numpy pandas ];
> +
> +  checkPhase = ''
> +    # PYTHONPATH='test' nosetests # fails because six is not found
> +    ${python.interpreter} -c 'import gtfparse'
> +  '';

use pythonImportsCheck
