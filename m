From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.progressbar2: Fix checkPhase
Date: Thu, 25 Jun 2020 17:23:00 +0000
Message-ID: <91493.rc445718196@nixpkgs.nixlore.dev>
In-Reply-To: <91493.patch.5358773f8560@nixpkgs.nixlore.dev>
References: <91493@nixpkgs.nixlore.dev> <91493.patch.5358773f8560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91493#discussion_r445718196
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/progressbar2/default.nix b/pkgs/development/python-modules/progressbar2/default.nix
> @@ -29,17 +29,17 @@ buildPythonPackage rec {
> [...]
>      pytestcache freezegun
>    ];
> -  # ignore tests on the nix wrapped setup.py and don't flake .eggs directory
> +  # ignore tests on the nix wrapped setup.py
>    checkPhase = ''
>      runHook preCheck
> -    ${python.interpreter} setup.py test --addopts "--ignore=.eggs"
> +    ${python.interpreter} setup.py test

they didn't clean cache files before uploading package, that's why some tests are failing
```suggestion
    find . -name '*.py[co]' -delete -o -name __pycache__ -delete
    ${python.interpreter} setup.py test
```
