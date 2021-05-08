From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.spacy: Add dependencies for 3.0.5
Date: Sat, 08 May 2021 17:39:24 +0000
Message-ID: <122112.rc628776503@nixpkgs.nixlore.dev>
In-Reply-To: <122112.rc628574324@nixpkgs.nixlore.dev>
References: <122112@nixpkgs.nixlore.dev> <122112.rc628574324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122112#discussion_r628776503
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spacy/legacy.nix b/pkgs/development/python-modules/spacy/legacy.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-Uy94rjFllSj622RTzd6UJaQmIniCw4gpeq/X57QcIpA=";
> +  };
> +
> +  # checkInputs = [ pytest spacy ];
> +  doCheck = false;

Have added `pythonImportsCheck`, this package's tests seem to depend on `spacy` which creates a circular dependency.
