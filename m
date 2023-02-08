From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.promnesia: init at 1.1.20230129
Date: Wed, 08 Feb 2023 01:57:27 +0000
Message-ID: <215228.rc1099551677@nixpkgs.nixlore.dev>
In-Reply-To: <215228.patch.31a85cd99058@nixpkgs.nixlore.dev>
References: <215228@nixpkgs.nixlore.dev> <215228.patch.31a85cd99058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215228#discussion_r1099551677
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cachew/default.nix b/pkgs/development/python-modules/cachew/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  propagatedBuildInputs = [ appdirs sqlalchemy ];
> +
> +  doCheck = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-4qjgvffInKRpKST9xbwwC2+m8h3ups0ZePyJLUU+KhA=";
> +  };

Move the src below version and format.

Also did you notice that the pypi sdist does not contain tests? We should fetch from GitHub I think.

```
cachew> running test
cachew> WARNING: Testing via this command is deprecated and will be removed in a future version. Users looking for a generic test entry point independent of test runner are encouraged to use tox.
cachew> running egg_info
cachew> writing src/cachew.egg-info/PKG-INFO
cachew> writing dependency_links to src/cachew.egg-info/dependency_links.txt
cachew> writing requirements to src/cachew.egg-info/requires.txt
cachew> writing top-level names to src/cachew.egg-info/top_level.txt
cachew> reading manifest file 'src/cachew.egg-info/SOURCES.txt'
cachew> adding license file 'LICENSE.txt'
cachew> writing manifest file 'src/cachew.egg-info/SOURCES.txt'
cachew> running build_ext
cachew> 
cachew> ----------------------------------------------------------------------
cachew> Ran 0 tests in 0.000s
cachew> 
cachew> OK
cachew> Finished executing setuptoolsCheckPhase
```

Also tests are run implicitly, which is deprecated. The project uses pytest, and we can use `pytestCheckHook` in `checkInputs` after updating the src.
