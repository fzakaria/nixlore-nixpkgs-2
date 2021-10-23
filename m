From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytm: init at 1.2.0
Date: Sat, 23 Oct 2021 05:09:36 +0000
Message-ID: <142609.rc734926524@nixpkgs.nixlore.dev>
In-Reply-To: <142609.patch.9d03ddeca9a4@nixpkgs.nixlore.dev>
References: <142609@nixpkgs.nixlore.dev> <142609.patch.9d03ddeca9a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142609#discussion_r734926524
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytm/default.nix b/pkgs/development/python-modules/pytm/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0icw2lx80mgwy5c2jl7w8s0f8kbzarzfvgshkwi8cw8rlby8zj5a";
> +  };
> +
> +  propagatedBuildInputs = [ pydal-pinned graphviz pandoc plantuml ];
> +
> +  doCheck = true;

Looks like it isn't running any tests:

```
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
```

This is typical of pypi sources I think, have you tried switching to github source?
