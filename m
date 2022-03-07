From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: add ofek
Date: Mon, 07 Mar 2022 05:40:53 +0000
Message-ID: <163088.rc820394761@nixpkgs.nixlore.dev>
In-Reply-To: <163088@nixpkgs.nixlore.dev>
References: <163088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163088#discussion_r820394761
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hatchling/default.nix b/pkgs/development/python-modules/hatchling/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    editables
> +    packaging
> +    pathspec
> +    pluggy
> +    tomli

`nix-build . -A python3Packages.hatchling`

build fails with
```
ERROR: Could not find a version that satisfies the requirement tomli~=2.0.0; python_version > "3" (from hatchling) (from versions: none)
ERROR: No matching distribution found for tomli~=2.0.0; python_version > "3"
```

sadly the tomli update pr hasn't been merged and it also will go in to staging which will take some time to reach the master branch https://github.com/NixOS/nixpkgs/pull/157735

i will test the builds and if they succeed then merge


so we can either leave this unmerged and then i merge this once the tomli pr is in master or i merge this in to staging

BTW afaik the hatchling does not need to be in nixpkgs for poetry2nix to be able to use it though since hatchling is not poetry, poetry2nix will need to add support for it

Thank you for your patience.
