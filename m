From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pysmartapp, python3Packages.pysmartthings, python3Packages.smhi, python3Packages.homeconnect
Date: Fri, 16 Apr 2021 19:08:05 +0000
Message-ID: <119628.rc615067963@nixpkgs.nixlore.dev>
In-Reply-To: <119628.patch.bb6e3478633c@nixpkgs.nixlore.dev>
References: <119628@nixpkgs.nixlore.dev> <119628.patch.bb6e3478633c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119628#discussion_r615067963
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/homeconnect/default.nix b/pkgs/development/python-modules/homeconnect/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    requests
> +    requests_oauthlib
> +  ];
> +
> +  pythonImportsCheck = [ "homeconnect" ];

```bash
Check whether the following modules can be imported: homeconnect
setuptoolsCheckPhase
Executing setuptoolsCheckPhase
running test
WARNING: Testing via this command is deprecated and will be removed in a future version. Users looking for a generic test entry point independent of test runner are encouraged to use tox.
running egg_info
writing homeconnect.egg-info/PKG-INFO
writing dependency_links to homeconnect.egg-info/dependency_links.txt
writing requirements to homeconnect.egg-info/requires.txt
writing top-level names to homeconnect.egg-info/top_level.txt
reading manifest file 'homeconnect.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'homeconnect.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
[...]
```

Thus, 

```suggestion
  # Project has no tests
  doCheck = false;
  pythonImportsCheck = [ "homeconnect" ];
```
