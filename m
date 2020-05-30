From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add python packages: pyensembl and its dependencies, gffutils
Date: Sat, 30 May 2020 20:17:27 +0000
Message-ID: <89213.rc432884047@nixpkgs.nixlore.dev>
In-Reply-To: <89213.patch.32da240a9991@nixpkgs.nixlore.dev>
References: <89213@nixpkgs.nixlore.dev> <89213.patch.32da240a9991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89213#discussion_r432884047
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datacache/default.nix b/pkgs/development/python-modules/datacache/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "b2ca31b2b9d3803a49645ab4f5b30fdd0820e833a81a6952b4ec3a68c8ee24a7";
> +  };
> +
> +  checkInputs = [ ];
> +  propagatedBuildInputs = [ pandas appdirs progressbar33 requests typechecks nose mock ];

not needed at runtime, should go in checkInputs if anything
```suggestion
  propagatedBuildInputs = [ pandas appdirs progressbar33 requests typechecks mock ];
```
