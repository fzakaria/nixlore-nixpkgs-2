From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysnow: fix build & tests
Date: Thu, 10 Sep 2020 22:13:11 +0000
Message-ID: <97716.rc486662533@nixpkgs.nixlore.dev>
In-Reply-To: <97716.patch.9592a9ec15aa@nixpkgs.nixlore.dev>
References: <97716@nixpkgs.nixlore.dev> <97716.patch.9592a9ec15aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97716#discussion_r486662533
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysnow/default.nix b/pkgs/development/python-modules/pysnow/default.nix
> @@ -15,10 +16,31 @@ buildPythonPackage rec {
> [...]
> -  };
> +  srcs = [
> +    # for the actual source. the github source is in painful poetry format.
> +    (fetchPypi {
> +        inherit pname version;
> +        sha256 = "5df61091470e48b5b3a6ea75637f69d3aacae20041487ea457a9a0e3093fba8c";
> +    })
> +    # for the tests - important because we make some dependency version subsitutions

you should be able to just use:
```
format = "pyproject";
```

and it should be able to build from source fine
