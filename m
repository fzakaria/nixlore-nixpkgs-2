From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.anybadge: init at 1.7.0
Date: Thu, 26 Aug 2021 16:29:01 +0000
Message-ID: <135764.rc696793698@nixpkgs.nixlore.dev>
In-Reply-To: <135764.patch.1f7711f0dd9d@nixpkgs.nixlore.dev>
References: <135764@nixpkgs.nixlore.dev> <135764.patch.1f7711f0dd9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135764#discussion_r696793698
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anybadge/default.nix b/pkgs/development/python-modules/anybadge/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  # setup.py reads its version from the TRAVIS_TAG environment variable
> +  TRAVIS_TAG = "v${version}";
> +
> +  # Standard checkPhase fails due to "ERROR: Could not find a version that
> +  # satisfies the requirement unittest (from versions: none)" after trying to
> +  # get an HTTPSConnection to /simple/unittest/
> +  checkPhase = ''
> +    python3 -m unittest tests/test_anybadge.py

`unittest` was added to [`tests_require`](https://github.com/jongracecox/anybadge/blob/master/setup.py#L25).

```suggestion
    ${python.interpreter} -m unittest tests/test_anybadge.py
```

Upstream uses pytest in Travis. Perhaps we could `pytestCheckHook` a try.

As reference: https://github.com/jongracecox/anybadge/pull/47
