From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Mon, 28 Aug 2023 07:06:41 +0000
Message-ID: <249464.rc1306997772@nixpkgs.nixlore.dev>
In-Reply-To: <249464.rc1305968357@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev> <249464.rc1305968357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#discussion_r1306997772
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybars3/default.nix b/pkgs/development/python-modules/pybars3/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  propagatedBuildInputs = [
> +    pymeta3
> +  ];
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    ${python3.interpreter} tests.py
> +    runHook postCheck

Neither pytest, nor `python -m unittest` can discover and run these tests due to an ambiguity in this repo about what `tests` refers to. Here's an example of what happens if we let the unittest tool discover and run these tests:

```
ImportError: 'tests' module incorrectly imported from '/build/pybars3-0.9.7/tests'. Expected '/build/pybars3-0.9.7'. Is this module globally installed?
```

Upstream [runs this `tests.py` file in CI](https://github.com/wbond/pybars3/blob/bd2ce03def75bb777da1aa1b0c3884e04382023e/.github/workflows/ci.yml#L39), so we think it's best to do the same thing ourselves.
