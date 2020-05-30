From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add python packages: pyensembl and its dependencies, gffutils
Date: Sat, 30 May 2020 20:18:55 +0000
Message-ID: <89213.rc432884257@nixpkgs.nixlore.dev>
In-Reply-To: <89213.patch.65d38119995b@nixpkgs.nixlore.dev>
References: <89213@nixpkgs.nixlore.dev> <89213.patch.65d38119995b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89213#discussion_r432884257
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyensembl/default.nix b/pkgs/development/python-modules/pyensembl/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "13dd05aba296e4acadb14de5a974e6f73834452851a36b9237917ae85b3e060f";
> +  };
> +
> +  checkInputs = [ ];
> +  propagatedBuildInputs = [ numpy pandas datacache six memoized-property gtfparse serializable tinytimer serializable ];
> +
> +  checkPhase = ''
> +    ${python.interpreter} -c 'import pyensembl'  # fails only in build environment because pyensembl creates a file in root directory

pythonImportsCheck
